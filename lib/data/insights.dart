import '../core/format.dart';

/// TVA déductible par taux (`expense_stats` → `tva_par_taux`).
class VatLine {
  const VatLine({required this.rate, required this.baseHt, required this.vat});

  final double rate;
  final double baseHt;
  final double vat;

  factory VatLine.fromJson(Map<String, dynamic> j) => VatLine(rate: toDouble0(j['taux']), baseHt: toDouble0(j['base_ht']), vat: toDouble0(j['tva']));
}

class VatSummary {
  const VatSummary({
    required this.lines,
    required this.total,
    required this.notAttached,
    this.withoutDetailBase,
    this.withoutDetailVat,
    this.withoutDetailCount = 0,
  });

  final List<VatLine> lines;
  final double total;

  /// TVA des factures non jointes : sans facture, elle ne se déduit pas.
  final double notAttached;
  final double? withoutDetailBase;
  final double? withoutDetailVat;
  final int withoutDetailCount;

  static VatSummary? fromJson(Object? v) {
    if (v is! Map) return null;
    final j = Map<String, dynamic>.from(v);
    final sd = toMap(j['sans_detail']);
    return VatSummary(
      lines: toMapList(j['taux']).map(VatLine.fromJson).toList(),
      total: toDouble0(j['total_tva']),
      notAttached: toDouble0(j['tva_factures_non_jointes']),
      withoutDetailBase: sd.isEmpty ? null : toDouble(sd['base_ht']),
      withoutDetailVat: sd.isEmpty ? null : toDouble(sd['tva']),
      withoutDetailCount: toInt(sd['factures']) ?? 0,
    );
  }

  /// Texte prêt à recopier sur la déclaration (ou à envoyer au comptable).
  String asText(String moisLabel) {
    final b = StringBuffer('TVA déductible sur achats — $moisLabel\n');
    for (final l in lines) {
      b.writeln('Taux ${Fmt.taux(l.rate)} : base HT ${Fmt.euro(l.baseHt)} · TVA ${Fmt.euro(l.vat)}');
    }
    if (withoutDetailCount > 0) {
      b.writeln('Factures sans détail ($withoutDetailCount) : base HT ${Fmt.euro(withoutDetailBase)} · TVA ${Fmt.euro(withoutDetailVat)}');
    }
    b.writeln('Total TVA : ${Fmt.euro(total)}');
    if (notAttached > 0) b.writeln('Dont TVA de factures non jointes : ${Fmt.euro(notAttached)} (non déductible sans la facture)');
    return b.toString().trim();
  }
}

/// `expense_price_alerts`.
class PriceAlert {
  const PriceAlert({
    required this.product,
    this.unit,
    required this.supplierId,
    required this.supplierName,
    required this.before,
    required this.after,
    required this.beforeDate,
    required this.afterDate,
    required this.changePct,
    required this.impact,
    required this.expenseId,
  });

  final String product;
  final String? unit;
  final int supplierId;
  final String supplierName;
  final double before;
  final double after;
  final String? beforeDate;
  final String? afterDate;
  final double changePct;
  final double impact;
  final int expenseId;

  bool get isIncrease => changePct > 0;

  factory PriceAlert.fromJson(Map<String, dynamic> j) {
    final f = toMap(j['fournisseur']);
    final a = toMap(j['avant']);
    final m = toMap(j['maintenant']);
    return PriceAlert(
      product: toStr(j['produit']) ?? '',
      unit: toStr(j['unite']),
      supplierId: toInt(f['id']) ?? 0,
      supplierName: toStr(f['nom']) ?? 'Fournisseur',
      before: toDouble0(a['prix_ht']),
      after: toDouble0(m['prix_ht']),
      beforeDate: toStr(a['date']),
      afterDate: toStr(m['date']),
      changePct: toDouble0(j['variation_pct']),
      impact: toDouble0(j['ecart_sur_derniere_facture_ht']),
      expenseId: toInt(m['expense_id']) ?? 0,
    );
  }
}

/// `expense_sales_ratio`.
class SalesRatio {
  const SalesRatio({
    required this.salesHt,
    required this.purchasesHt,
    required this.foodPurchasesHt,
    this.purchasesPct,
    this.foodPct,
    this.reason,
    this.previousPurchasesPct,
    this.previousFoodPct,
  });

  final double salesHt;
  final double purchasesHt;
  final double foodPurchasesHt;
  final double? purchasesPct;
  final double? foodPct;
  final String? reason;
  final double? previousPurchasesPct;
  final double? previousFoodPct;

  factory SalesRatio.fromJson(Map<String, dynamic> j) {
    final p = toMap(j['mois_precedent']);
    return SalesRatio(
      salesHt: toDouble0(j['ventes_ht']),
      purchasesHt: toDouble0(j['achats_ht']),
      foodPurchasesHt: toDouble0(j['achats_matiere_ht']),
      purchasesPct: toDouble(j['part_achats_pct']),
      foodPct: toDouble(j['part_matiere_pct']),
      reason: toStr(j['motif']),
      previousPurchasesPct: toDouble(p['part_achats_pct']),
      previousFoodPct: toDouble(p['part_matiere_pct']),
    );
  }
}
