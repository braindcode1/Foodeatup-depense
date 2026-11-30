import 'insights.dart';
import 'models.dart';

/// Filtres de la liste des dépenses (`list_expenses`).
class ExpenseFilter {
  const ExpenseFilter({this.status, this.search, this.dateFrom, this.dateTo, this.category, this.supplierId, this.hasReceipt});

  final ExpenseStatus? status;
  final String? search;
  final String? dateFrom;
  final String? dateTo;
  final String? category;
  final int? supplierId;
  final bool? hasReceipt;

  ExpenseFilter copyWith({ExpenseStatus? status, bool clearStatus = false, String? search, bool? hasReceipt, bool clearReceipt = false}) => ExpenseFilter(
    status: clearStatus ? null : (status ?? this.status),
    search: search ?? this.search,
    dateFrom: dateFrom,
    dateTo: dateTo,
    category: category,
    supplierId: supplierId,
    hasReceipt: clearReceipt ? null : (hasReceipt ?? this.hasReceipt),
  );

  Map<String, dynamic> toArgs() => {
    if (status != null) 'status': status!.code,
    if (search != null && search!.trim().isNotEmpty) 'search': search!.trim(),
    if (dateFrom != null) 'date_from': dateFrom,
    if (dateTo != null) 'date_to': dateTo,
    if (category != null) 'category': category,
    if (supplierId != null) 'supplier_id': supplierId,
    if (hasReceipt != null) 'has_receipt': hasReceipt,
  };
}

/// Une page d'une facture à lire : photo JPEG déjà réduite, ou PDF.
class InvoicePage {
  const InvoicePage({required this.bytes, required this.isPdf});

  final List<int> bytes;
  final bool isPdf;
}

/// Tout ce que l'application demande au serveur. Deux versions : le vrai serveur MCP et la démo.
abstract class ExpensesApi {
  bool get isDemo;

  Future<List<Establishment>> listEstablishments();

  Future<ExpensePage> listExpenses(ExpenseFilter filter, {String? cursor, int limit = 30});
  Future<ExpenseDetail> getExpense(int id);
  Future<ExpenseStats> stats({required String month, String groupBy = 'category'});

  /// Même calcul que [stats], sur une période libre (366 jours au plus) : sert la courbe sur 6 mois.
  Future<ExpenseStats> statsRange({required String dateFrom, required String dateTo, String groupBy = 'month'});
  Future<String> receiptLink(int expenseId);
  Future<List<PriceAlert>> priceAlerts({int months = 6, double thresholdPct = 5});
  Future<SalesRatio> salesRatio(String month);
  Future<WriteResult> attachReceipt(int expenseId, {List<InvoicePage>? pages, String? scanId, bool confirm = false});
  Future<WriteResult> updateExpense(int id, Map<String, dynamic> changes, {bool confirm = false});
  Future<WriteResult> deleteExpense(int id, {bool confirm = false});

  Future<ScanPreview> scanInvoice(List<InvoicePage> pages);
  Future<WriteResult> saveScanned(String scanId, Map<String, dynamic> corrections, {bool confirm = false});

  /// Facture électronique (Factur-X, XML CII ou UBL) lue sans IA. Rend le même aperçu que [scanInvoice].
  /// Lève une erreur 422 quand le PDF ne porte pas de XML : l'appelant repasse alors par [scanInvoice].
  Future<ScanPreview> importEInvoice(InvoicePage file);

  /// Relier une ligne de facture à une fiche ingrédient. Sans [ingredientId] (et [unlink] faux) : propositions.
  /// Sans [confirm] : aperçu. [updatePrice] reporte le prix payé sur la fiche.
  Future<LineLink> linkLineToIngredient(
    int itemId, {
    int? ingredientId,
    bool unlink = false,
    double? ingredientQuantity,
    bool updatePrice = false,
    bool confirm = false,
  });

  Future<List<Supplier>> listSuppliers({String? name});
  Future<Supplier> getSupplier(int id);
  Future<List<SupplierProduct>> supplierProducts(int id);
  Future<int> createSupplier(Map<String, dynamic> fields);
  Future<WriteResult> updateSupplier(int id, Map<String, dynamic> fields, {bool confirm = false});

  Future<List<CategoryGroup>> categories();
  Future<AccountantCheck> checkForAccountant(String month);
  Future<CategorizeResult> categorize(String month, {bool confirm = false, Map<int, String>? assign});
  Future<WriteResult> sendToAccountant(String month, {bool confirm = false});
}
