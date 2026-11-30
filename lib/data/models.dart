import 'package:freezed_annotation/freezed_annotation.dart';

import '../core/format.dart';
import 'insights.dart';

part 'models.freezed.dart';

/// Modèles lus sur les réponses RÉELLES du serveur MCP (test/fixtures). La lecture est tolérante :
/// un champ absent ou écrit en texte (« 48.66 ») ne fait jamais planter l'écran.

@Freezed(toJson: false, fromJson: false)
abstract class Establishment with _$Establishment {
  const factory Establishment({required int id, required String name, String? city}) = _Establishment;

  factory Establishment.fromJson(Map<String, dynamic> j) =>
      Establishment(id: toInt(j['id']) ?? 0, name: toStr(j['nom'] ?? j['name']) ?? 'Restaurant', city: toStr(j['ville']));
}

enum ExpenseStatus {
  enAttente('en_attente', 'À payer'),
  payee('payee', 'Payée'),
  decline('decline', 'Refusée');

  const ExpenseStatus(this.code, this.label);
  final String code;
  final String label;

  static ExpenseStatus parse(Object? v) => ExpenseStatus.values.firstWhere((s) => s.code == v, orElse: () => ExpenseStatus.enAttente);
}

enum PaymentMethod {
  especes('especes', 'Espèces'),
  carte('carte', 'Carte'),
  virement('virement', 'Virement'),
  cheque('cheque', 'Chèque');

  const PaymentMethod(this.code, this.label);
  final String code;
  final String label;

  static PaymentMethod? parse(Object? v) {
    for (final m in PaymentMethod.values) {
      if (m.code == v) return m;
    }
    return null;
  }
}

/// Une ligne de `list_expenses`.
@Freezed(toJson: false, fromJson: false)
abstract class ExpenseRow with _$ExpenseRow {
  const factory ExpenseRow({
    required int id,
    required String number,
    String? supplierName,
    int? supplierId,
    String? invoiceReference,
    required ExpenseStatus status,
    String? category,
    String? purchaseDate,
    String? dueDate,
    String? paidAt,
    PaymentMethod? paymentMethod,
    required double totalHt,
    required double totalTva,
    required double total,
    required bool hasReceipt,
  }) = _ExpenseRow;

  factory ExpenseRow.fromJson(Map<String, dynamic> j) => ExpenseRow(
    id: toInt(j['id']) ?? 0,
    number: toStr(j['expense_number']) ?? '',
    supplierName: toStr(j['supplier_name']),
    supplierId: toInt(j['supplier_id']),
    invoiceReference: toStr(j['supplier_invoice_reference']),
    status: ExpenseStatus.parse(j['status']),
    category: toStr(j['category']),
    purchaseDate: toStr(j['purchase_date']),
    dueDate: toStr(j['due_date']),
    paidAt: toStr(j['paid_at']),
    paymentMethod: PaymentMethod.parse(j['payment_method']),
    totalHt: toDouble0(j['total_ht']),
    totalTva: toDouble0(j['total_tva']),
    total: toDouble0(j['total_amount']),
    hasReceipt: toBool(j['has_receipt']),
  );
}

@Freezed(toJson: false, fromJson: false)
abstract class ExpensePage with _$ExpensePage {
  const factory ExpensePage({required List<ExpenseRow> items, String? nextCursor}) = _ExpensePage;

  factory ExpensePage.fromJson(Map<String, dynamic> j) =>
      ExpensePage(items: toMapList(j['data']).map(ExpenseRow.fromJson).toList(), nextCursor: toStr(j['next_cursor']));
}

@Freezed(toJson: false, fromJson: false)
abstract class ExpenseItem with _$ExpenseItem {
  const factory ExpenseItem({
    int? id,
    required String name,
    required double quantity,
    String? unit,
    required double unitPrice,
    required double taxRate,
    required double totalHt,
    String? category,
    int? ingredientId,
    double? ingredientQuantity,
  }) = _ExpenseItem;

  factory ExpenseItem.fromJson(Map<String, dynamic> j) {
    final q = toDouble0(j['quantity']);
    final pu = toDouble0(j['unit_price']);
    return ExpenseItem(
      id: toInt(j['id']),
      name: toStr(j['name']) ?? '',
      quantity: q,
      unit: toStr(j['unit']),
      unitPrice: pu,
      taxRate: toDouble0(j['tax_rate']),
      totalHt: toDouble(j['total_price'] ?? j['total_ht']) ?? q * pu,
      category: toStr(j['category']),
      ingredientId: toInt(j['ingredient_id']),
      ingredientQuantity: toDouble(j['ingredient_quantity']),
    );
  }

  /// Pour renvoyer une ligne corrigée à `save_scanned_expense`.
  const ExpenseItem._();

  Map<String, dynamic> toArgs() => {
    'name': name,
    'quantity': quantity,
    if (unit != null) 'unit': unit,
    'unit_price': unitPrice,
    'tax_rate': taxRate,
    if (category != null) 'category': category,
  };
}

/// `get_expense`.
@Freezed(toJson: false, fromJson: false)
abstract class ExpenseDetail with _$ExpenseDetail {
  const factory ExpenseDetail({
    required int id,
    required String number,
    required ExpenseStatus status,
    String? supplierName,
    int? supplierId,
    String? category,
    String? purchaseDate,
    String? dueDate,
    String? paidAt,
    String? invoiceReference,
    required bool hasReceipt,
    required double subtotal,
    required double tax,
    required double total,
    PaymentMethod? paymentMethod,
    String? notes,
    required List<ExpenseItem> items,
  }) = _ExpenseDetail;

  factory ExpenseDetail.fromJson(Map<String, dynamic> j) => ExpenseDetail(
    id: toInt(j['id']) ?? 0,
    number: toStr(j['expense_number']) ?? '',
    status: ExpenseStatus.parse(j['status']),
    supplierName: toStr(j['supplier']),
    supplierId: toInt(j['supplier_id']),
    category: toStr(j['category']),
    purchaseDate: toStr(j['purchase_date']),
    dueDate: toStr(j['due_date']),
    paidAt: toStr(j['paid_at']),
    invoiceReference: toStr(j['supplier_invoice_reference']),
    hasReceipt: toBool(j['has_receipt']),
    subtotal: toDouble0(j['subtotal']),
    tax: toDouble0(j['tax_amount']),
    total: toDouble0(j['total_amount']),
    paymentMethod: PaymentMethod.parse(j['payment_method']),
    notes: toStr(j['notes']),
    items: toMapList(j['items']).map(ExpenseItem.fromJson).toList(),
  );
}

@Freezed(toJson: false, fromJson: false)
abstract class Category with _$Category {
  const factory Category({required String key, required String label, required String account, String? accountLabel, String? examples}) = _Category;

  factory Category.fromJson(Map<String, dynamic> j) => Category(
    key: toStr(j['cle']) ?? '',
    label: toStr(j['libelle']) ?? '',
    account: toStr(j['compte']) ?? '',
    accountLabel: toStr(j['compte_libelle']),
    examples: toStr(j['exemples']),
  );
}

@Freezed(toJson: false, fromJson: false)
abstract class CategoryGroup with _$CategoryGroup {
  const factory CategoryGroup({required String key, required String label, required List<Category> categories}) = _CategoryGroup;

  factory CategoryGroup.fromJson(Map<String, dynamic> j) =>
      CategoryGroup(key: toStr(j['cle']) ?? '', label: toStr(j['libelle']) ?? '', categories: toMapList(j['categories']).map(Category.fromJson).toList());
}

/// `expense_stats`.
@Freezed(toJson: false, fromJson: false)
abstract class StatsGroup with _$StatsGroup {
  const factory StatsGroup({
    required String key,
    required String label,
    String? account,
    required double ht,
    required double ttc,
    required int count,
    required double sharePct,
  }) = _StatsGroup;

  factory StatsGroup.fromJson(Map<String, dynamic> j) => StatsGroup(
    key: toStr(j['cle']) ?? '',
    label: toStr(j['libelle']) ?? '',
    account: toStr(j['compte']),
    ht: toDouble0(j['ht']),
    ttc: toDouble0(j['ttc']),
    count: toInt(j['n']) ?? 0,
    sharePct: toDouble0(j['part_pct']),
  );
}

@Freezed(toJson: false, fromJson: false)
abstract class ExpenseStats with _$ExpenseStats {
  const factory ExpenseStats({
    required int count,
    required double totalHt,
    required double totalTva,
    required double totalTtc,
    required double paidTtc,
    required double toPayTtc,
    required int missingReceipts,
    required List<StatsGroup> groups,
    VatSummary? vat,
  }) = _ExpenseStats;

  factory ExpenseStats.fromJson(Map<String, dynamic> j) {
    final t = toMap(j['totaux']);
    return ExpenseStats(
      count: toInt(t['nombre']) ?? 0,
      totalHt: toDouble0(t['total_ht']),
      totalTva: toDouble0(t['total_tva']),
      totalTtc: toDouble0(t['total_ttc']),
      paidTtc: toDouble0(t['paye_ttc']),
      toPayTtc: toDouble0(t['a_payer_ttc']),
      missingReceipts: toInt(t['factures_manquantes']) ?? 0,
      groups: toMapList(j['groupes']).map(StatsGroup.fromJson).toList(),
      vat: VatSummary.fromJson(j['tva_par_taux']),
    );
  }
}

@Freezed(toJson: false, fromJson: false)
abstract class Supplier with _$Supplier {
  const factory Supplier({
    required int id,
    required String name,
    String? address,
    String? postalCode,
    String? city,
    String? email,
    String? phone,
    String? siret,
    String? vatNumber,
    String? type,
  }) = _Supplier;

  factory Supplier.fromJson(Map<String, dynamic> j) => Supplier(
    id: toInt(j['id']) ?? 0,
    name: toStr(j['name'] ?? j['nom']) ?? '',
    address: toStr(j['adresse']),
    postalCode: toStr(j['code_postal']),
    city: toStr(j['ville']),
    email: toStr(j['email']),
    phone: toStr(j['phone'] ?? j['tel']),
    siret: toStr(j['siret']),
    vatNumber: toStr(j['vat_number']),
    type: toStr(j['type']),
  );
}

@Freezed(toJson: false, fromJson: false)
abstract class SupplierProduct with _$SupplierProduct {
  const factory SupplierProduct({required int id, String? name, double? unitPrice, String? packaging, double? packagePrice, String? unit}) = _SupplierProduct;

  factory SupplierProduct.fromJson(Map<String, dynamic> j) => SupplierProduct(
    id: toInt(j['id']) ?? 0,
    name: toStr(j['produit']),
    unitPrice: toDouble(j['prix_unitaire']),
    packaging: toStr(j['conditionnement']),
    packagePrice: toDouble(j['prix_du_colis']),
    unit: toStr(j['unite']),
  );
}

/// Ce qui manque à une dépense pour le comptable.
@Freezed(toJson: false, fromJson: false)
abstract class Missing with _$Missing {
  const factory Missing({required String key, required String text, required bool blocking}) = _Missing;

  factory Missing.fromJson(Map<String, dynamic> j) => Missing(key: toStr(j['cle']) ?? '', text: toStr(j['texte']) ?? '', blocking: toBool(j['bloquant']));
}

@Freezed(toJson: false, fromJson: false)
abstract class CheckRow with _$CheckRow {
  const factory CheckRow({
    required int expenseId,
    required String number,
    String? date,
    String? supplier,
    required double ttc,
    String? category,
    required List<Missing> missing,
  }) = _CheckRow;

  factory CheckRow.fromJson(Map<String, dynamic> j) => CheckRow(
    expenseId: toInt(j['expense_id']) ?? 0,
    number: toStr(j['numero']) ?? '',
    date: toStr(j['date']),
    supplier: toStr(j['fournisseur']),
    ttc: toDouble0(j['ttc']),
    category: toStr(j['categorie']),
    missing: toMapList(j['manque']).map(Missing.fromJson).toList(),
  );
}

@Freezed(toJson: false, fromJson: false)
abstract class AccountTotal with _$AccountTotal {
  const factory AccountTotal({required String account, required String label, required double ht, required int count}) = _AccountTotal;

  factory AccountTotal.fromJson(Map<String, dynamic> j) =>
      AccountTotal(account: toStr(j['compte']) ?? '', label: toStr(j['libelle']) ?? '', ht: toDouble0(j['ht']), count: toInt(j['nombre']) ?? 0);
}

/// `check_expenses_for_accountant`.
@Freezed(toJson: false, fromJson: false)
abstract class AccountantCheck with _$AccountantCheck {
  const factory AccountantCheck({
    required String month,
    required int ready,
    required int toComplete,
    required int blocking,
    required List<CheckRow> rows,
    required List<AccountTotal> byAccount,
    String? note,
  }) = _AccountantCheck;

  const AccountantCheck._();

  int get total => ready + toComplete;

  factory AccountantCheck.fromJson(Map<String, dynamic> j) => AccountantCheck(
    month: toStr(j['mois']) ?? '',
    ready: toInt(j['pretes']) ?? 0,
    toComplete: toInt(j['a_completer']) ?? 0,
    blocking: toInt(j['bloquantes']) ?? 0,
    rows: toMapList(j['depenses']).map(CheckRow.fromJson).toList(),
    byAccount: toMapList(j['par_compte']).map(AccountTotal.fromJson).toList(),
    note: toStr(j['note']),
  );
}

@Freezed(toJson: false, fromJson: false)
abstract class CategoryProposal with _$CategoryProposal {
  const factory CategoryProposal({
    required int expenseId,
    required String number,
    String? supplier,
    String? current,
    String? proposed,
    String? reason,
    String? confidence,
  }) = _CategoryProposal;

  factory CategoryProposal.fromJson(Map<String, dynamic> j) => CategoryProposal(
    expenseId: toInt(j['expense_id']) ?? 0,
    number: toStr(j['numero']) ?? '',
    supplier: toStr(j['fournisseur']),
    current: toStr(j['actuelle']),
    proposed: toStr(j['proposee']),
    reason: toStr(j['raison']),
    confidence: toStr(j['confiance']),
  );
}

@Freezed(toJson: false, fromJson: false)
abstract class VatRate with _$VatRate {
  const factory VatRate({required double rate, required double ht, required double tva}) = _VatRate;

  factory VatRate.fromJson(Map<String, dynamic> j) => VatRate(rate: toDouble0(j['taux']), ht: toDouble0(j['ht']), tva: toDouble0(j['tva']));
}

/// Fournisseur retrouvé (SIRET ou nom) ou lu sur la facture.
@Freezed(toJson: false, fromJson: false)
abstract class ScanSupplier with _$ScanSupplier {
  const factory ScanSupplier({int? existingId, String? existingName, String? matchedBy, String? name, String? siret, String? vatNumber}) = _ScanSupplier;

  factory ScanSupplier.fromJson(Map<String, dynamic> j) {
    final ex = toMap(j['existant']);
    final lu = toMap(j['lu']);
    return ScanSupplier(
      existingId: toInt(ex['id']),
      existingName: toStr(ex['name']),
      matchedBy: toStr(ex['par']),
      name: toStr(lu['name']),
      siret: toStr(lu['siret']),
      vatNumber: toStr(lu['vat_number']),
    );
  }
}

/// `scan_expense_invoice` : aperçu, rien n'est enregistré. Le `scanId` vaut 2 h.
@Freezed(toJson: false, fromJson: false)
abstract class ScanPreview with _$ScanPreview {
  const factory ScanPreview({
    required String scanId,
    DateTime? expiresAt,
    required ScanSupplier supplier,
    String? invoiceNumber,
    String? purchaseDate,
    String? dueDate,
    required List<ExpenseItem> lines,
    required double ht,
    required double tva,
    required double ttc,
    required List<VatRate> byRate,
    double? readTtc,
    required List<String> warnings,
    String? duplicateNumber,
    String? duplicateDate,
    String? category,
    String? categoryLabel,
    String? categoryReason,
    required int pages,
  }) = _ScanPreview;

  const ScanPreview._();

  bool expired(DateTime now) => expiresAt != null && expiresAt!.isBefore(now);

  factory ScanPreview.fromJson(Map<String, dynamic> j) {
    final calc = toMap(j['totaux_calcules']);
    final lus = toMap(j['totaux_lus']);
    final doublon = toMap(j['doublon']);
    final av = j['avertissements'];
    return ScanPreview(
      scanId: toStr(j['scan_id']) ?? '',
      expiresAt: DateTime.tryParse(toStr(j['expire_at']) ?? ''),
      supplier: ScanSupplier.fromJson(toMap(j['fournisseur'])),
      invoiceNumber: toStr(j['invoice_number']),
      purchaseDate: toStr(j['purchase_date']),
      dueDate: toStr(j['due_date']),
      lines: toMapList(j['lignes']).map(ExpenseItem.fromJson).toList(),
      ht: toDouble0(calc['ht']),
      tva: toDouble0(calc['tva']),
      ttc: toDouble0(calc['ttc']),
      byRate: toMapList(calc['par_taux']).map(VatRate.fromJson).toList(),
      readTtc: toDouble(lus['ttc']),
      warnings: av is List ? av.map((e) => e is Map ? (e['texte'] ?? e['message'] ?? '').toString() : e.toString()).toList() : const [],
      duplicateNumber: toStr(doublon['numero']),
      duplicateDate: toStr(doublon['date']),
      category: toStr(j['categorie']),
      categoryLabel: toStr(j['categorie_libelle']),
      categoryReason: toStr(j['categorie_raison']),
      pages: toInt(j['pages']) ?? 1,
    );
  }
}

/// Réponse d'une écriture : aperçu (`applied` faux) puis exécution avec `confirm: true`.
class WriteResult {
  const WriteResult({required this.applied, required this.message, this.data = const {}});

  final bool applied;
  final String message;
  final Map<String, dynamic> data;

  factory WriteResult.fromJson(Map<String, dynamic> j) => WriteResult(
    applied: toBool(j['applied'] ?? j['success']),
    message: (toStr(j['message']) ?? '').replaceFirst(RegExp(r'\s*Renvoyez confirm:true[^.]*\.?'), '').trim(),
    data: j,
  );
}

/// `categorize_expenses`.
class CategorizeResult {
  const CategorizeResult({required this.applied, required this.proposals, required this.withoutProposal, required this.message});

  final bool applied;
  final List<CategoryProposal> proposals;
  final int withoutProposal;
  final String message;

  factory CategorizeResult.fromJson(Map<String, dynamic> j) => CategorizeResult(
    applied: toBool(j['applied']),
    proposals: toMapList(j['propositions']).map(CategoryProposal.fromJson).toList(),
    withoutProposal: toInt(j['sans_proposition']) ?? 0,
    message: toStr(j['message']) ?? '',
  );
}

/// Fiche ingrédient proposée pour une ligne (`link_expense_line_to_ingredient` sans `ingredient_id`).
class IngredientSuggestion {
  const IngredientSuggestion({required this.id, required this.name, this.unit, this.pricePerUnit, this.priceUnit, this.score = 0});

  final int id;
  final String name;
  final String? unit;
  final double? pricePerUnit;
  final String? priceUnit;
  final int score;

  factory IngredientSuggestion.fromJson(Map<String, dynamic> j) => IngredientSuggestion(
    id: toInt(j['ingredient_id']) ?? 0,
    name: toStr(j['name']) ?? '',
    unit: toStr(j['unit']),
    pricePerUnit: toDouble(j['price_per_unit']),
    priceUnit: toStr(j['price_unit']),
    score: toInt(j['score']) ?? 0,
  );
}

/// Réponse de `link_expense_line_to_ingredient` : propositions, aperçu ou résultat.
class LineLink {
  const LineLink({
    this.suggestions = const [],
    this.linkedId,
    this.linkedName,
    this.oldPrice,
    this.newPrice,
    this.priceUnit,
    this.priceReason,
    this.applied = false,
    this.message,
  });

  final List<IngredientSuggestion> suggestions;
  final int? linkedId;
  final String? linkedName;
  final double? oldPrice;
  final double? newPrice;
  final String? priceUnit;
  final String? priceReason;
  final bool applied;
  final String? message;

  factory LineLink.fromJson(Map<String, dynamic> j) {
    final lie = toMap(j['actuellement_reliee_a']);
    final prix = toMap(j['prix']);
    return LineLink(
      suggestions: toMapList(j['suggestions']).map(IngredientSuggestion.fromJson).toList(),
      linkedId: toInt(lie['ingredient_id']),
      linkedName: toStr(lie['name']),
      oldPrice: toDouble(prix['ancien']),
      newPrice: toDouble(prix['nouveau']),
      priceUnit: toStr(prix['par']),
      priceReason: toStr(prix['motif']),
      applied: j['applied'] == true,
      message: toStr(j['message']),
    );
  }
}
