import 'dart:convert';

import '../core/mcp_client.dart';
import '../core/mcp_error.dart';
import '../core/format.dart';
import 'expenses_api.dart';
import 'insights.dart';
import 'models.dart';

/// Le vrai serveur : chaque méthode appelle un outil MCP FoodEatUp, sur le restaurant choisi.
class ExpensesApiMcp implements ExpensesApi {
  ExpensesApiMcp(this.client, {this.establishmentId});

  final McpClient client;

  /// Null tant que le restaurant n'est pas choisi (seul `list_my_establishments` est alors permis).
  int? establishmentId;

  List<CategoryGroup>? _categories;

  @override
  bool get isDemo => false;

  Future<Map<String, dynamic>> _call(String tool, [Map<String, dynamic> args = const {}]) {
    final id = establishmentId;
    return client.call(tool, {...args, 'establishment_id': ?id});
  }

  static Map<String, dynamic> _sources(List<InvoicePage> pages) {
    final pdf = pages.where((p) => p.isPdf).toList();
    if (pdf.isNotEmpty) return {'pdf_base64': base64Encode(pdf.first.bytes)};
    if (pages.length == 1) return {'image_base64': base64Encode(pages.first.bytes)};
    return {
      'pages': [
        for (final p in pages) {'image_base64': base64Encode(p.bytes)},
      ],
    };
  }

  @override
  Future<List<Establishment>> listEstablishments() async {
    final r = await client.call('list_my_establishments', const {});
    final list = r['boutiques'];
    return list is List ? list.whereType<Map>().map((m) => Establishment.fromJson(Map<String, dynamic>.from(m))).toList() : const [];
  }

  @override
  Future<ExpensePage> listExpenses(ExpenseFilter filter, {String? cursor, int limit = 30}) async =>
      ExpensePage.fromJson(await _call('list_expenses', {...filter.toArgs(), 'limit': limit, 'cursor': ?cursor}));

  @override
  Future<ExpenseDetail> getExpense(int id) async => ExpenseDetail.fromJson(await _call('get_expense', {'expense_id': id}));

  @override
  Future<ExpenseStats> stats({required String month, String groupBy = 'category'}) async =>
      ExpenseStats.fromJson(await _call('expense_stats', {'month': month, 'group_by': groupBy}));

  @override
  Future<ExpenseStats> statsRange({required String dateFrom, required String dateTo, String groupBy = 'month'}) async =>
      ExpenseStats.fromJson(await _call('expense_stats', {'date_from': dateFrom, 'date_to': dateTo, 'group_by': groupBy}));

  @override
  Future<List<PriceAlert>> priceAlerts({int months = 6, double thresholdPct = 5}) async =>
      toMapList((await _call('expense_price_alerts', {'months': months, 'threshold_pct': thresholdPct}))['alertes']).map(PriceAlert.fromJson).toList();

  @override
  Future<SalesRatio> salesRatio(String month) async => SalesRatio.fromJson(await _call('expense_sales_ratio', {'month': month}));

  @override
  Future<String> receiptLink(int expenseId) async {
    final r = await _call('get_expense_receipt_link', {'expense_id': expenseId});
    final url = r['download_url']?.toString();
    if (url == null || url.isEmpty) throw McpException('Aucune facture jointe à cette dépense.', status: 404);
    return url;
  }

  @override
  Future<WriteResult> attachReceipt(int expenseId, {List<InvoicePage>? pages, String? scanId, bool confirm = false}) async => WriteResult.fromJson(
    await _call('attach_expense_receipt', {'expense_id': expenseId, 'scan_id': ?scanId, if (pages != null) ..._sources(pages), if (confirm) 'confirm': true}),
  );

  @override
  Future<WriteResult> updateExpense(int id, Map<String, dynamic> changes, {bool confirm = false}) async =>
      WriteResult.fromJson(await _call('update_expense', {...changes, 'expense_id': id, if (confirm) 'confirm': true}));

  @override
  Future<WriteResult> deleteExpense(int id, {bool confirm = false}) async =>
      WriteResult.fromJson(await _call('delete_expense', {'expense_id': id, if (confirm) 'confirm': true}));

  @override
  Future<ScanPreview> scanInvoice(List<InvoicePage> pages) async => ScanPreview.fromJson(await _call('scan_expense_invoice', _sources(pages)));

  @override
  Future<WriteResult> saveScanned(String scanId, Map<String, dynamic> corrections, {bool confirm = false}) async =>
      WriteResult.fromJson(await _call('save_scanned_expense', {...corrections, 'scan_id': scanId, if (confirm) 'confirm': true}));

  @override
  Future<ScanPreview> importEInvoice(InvoicePage file) async =>
      ScanPreview.fromJson(await _call('import_e_invoice', {file.isPdf ? 'pdf_base64' : 'xml_base64': base64Encode(file.bytes)}));

  @override
  Future<LineLink> linkLineToIngredient(
    int itemId, {
    int? ingredientId,
    bool unlink = false,
    double? ingredientQuantity,
    bool updatePrice = false,
    bool confirm = false,
  }) async => LineLink.fromJson(
    await _call('link_expense_line_to_ingredient', {
      'expense_item_id': itemId,
      if (unlink) 'ingredient_id': null else 'ingredient_id': ?ingredientId,
      'ingredient_quantity': ?ingredientQuantity,
      if (updatePrice) 'update_price': true,
      if (confirm) 'confirm': true,
    }),
  );

  @override
  Future<List<Supplier>> listSuppliers({String? name}) async {
    final r = await _call('list_suppliers', {if (name != null && name.isNotEmpty) 'name': name});
    final list = r['data'];
    return list is List ? list.whereType<Map>().map((m) => Supplier.fromJson(Map<String, dynamic>.from(m))).toList() : const [];
  }

  @override
  Future<Supplier> getSupplier(int id) async {
    final r = await _call('get_supplier', {'supplier_id': id});
    return Supplier.fromJson(r['data'] is Map ? Map<String, dynamic>.from(r['data'] as Map) : r);
  }

  @override
  Future<List<SupplierProduct>> supplierProducts(int id) async {
    final r = await _call('list_supplier_products', {'fournisseur_id': id});
    final list = r['lignes'];
    return list is List ? list.whereType<Map>().map((m) => SupplierProduct.fromJson(Map<String, dynamic>.from(m))).toList() : const [];
  }

  @override
  Future<int> createSupplier(Map<String, dynamic> fields) async {
    final r = await _call('create_supplier', fields);
    final id = r['supplier_id'];
    if (id is! int) throw McpException(r['message']?.toString() ?? 'Fournisseur non créé.', status: 422);
    return id;
  }

  @override
  Future<WriteResult> updateSupplier(int id, Map<String, dynamic> fields, {bool confirm = false}) async =>
      WriteResult.fromJson(await _call('update_supplier', {...fields, 'supplier_id': id, if (confirm) 'confirm': true}));

  @override
  Future<List<CategoryGroup>> categories() async {
    if (_categories != null) return _categories!;
    final r = await _call('list_expense_categories');
    final list = r['groupes'];
    return _categories = list is List ? list.whereType<Map>().map((m) => CategoryGroup.fromJson(Map<String, dynamic>.from(m))).toList() : const [];
  }

  @override
  Future<AccountantCheck> checkForAccountant(String month) async => AccountantCheck.fromJson(await _call('check_expenses_for_accountant', {'month': month}));

  @override
  Future<CategorizeResult> categorize(String month, {bool confirm = false, Map<int, String>? assign}) async => CategorizeResult.fromJson(
    await _call('categorize_expenses', {
      'month': month,
      if (assign != null && assign.isNotEmpty) 'assign': {for (final e in assign.entries) '${e.key}': e.value},
      if (confirm) 'confirm': true,
    }),
  );

  @override
  Future<WriteResult> sendToAccountant(String month, {bool confirm = false}) async =>
      WriteResult.fromJson(await _call('send_expenses_to_accountant', {'month': month, if (confirm) 'confirm': true}));
}
