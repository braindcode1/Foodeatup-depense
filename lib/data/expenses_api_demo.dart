import '../core/format.dart';
import '../core/mcp_error.dart';
import 'expenses_api.dart';
import 'insights.dart';
import 'models.dart';

/// Mode démo : données FICTIVES (restaurant « Le Bistrot du Marché »), gardées en mémoire, jamais
/// envoyées au serveur et jamais mélangées aux vraies. Mêmes règles que le serveur (aperçu puis accord).
class ExpensesApiDemo implements ExpensesApi {
  ExpensesApiDemo({DateTime? now}) : _now = now ?? DateTime.now() {
    _seed();
  }

  final DateTime _now;
  final List<ExpenseDetail> _expenses = [];
  final List<Supplier> _suppliers = [];
  int _nextId = 100;
  int _scan = 0;
  final Map<String, ScanPreview> _scans = {};

  static const _groupes = [
    (
      'achats',
      'Achats pour la cuisine et le bar',
      [('ingredients', 'Denrées alimentaires', '601000'), ('boissons', 'Boissons', '607000'), ('emballages', 'Emballages à emporter', '602600')],
    ),
    (
      'fonctionnement',
      'Fonctionnement du restaurant',
      [
        ('fournitures', 'Produits d\'entretien et petites fournitures', '606300'),
        ('energie', 'Eau, gaz, électricité', '606100'),
        ('loyer', 'Loyer et charges locatives', '613200'),
      ],
    ),
    (
      'services',
      'Services et prestataires',
      [
        ('honoraires', 'Honoraires (comptable, avocat)', '622600'),
        ('banque', 'Frais bancaires et de paiement', '627000'),
        ('logiciels', 'Logiciels et abonnements', '651100'),
      ],
    ),
  ];

  @override
  bool get isDemo => true;

  String _d(int day, [int monthOffset = 0]) => Fmt.iso(DateTime(_now.year, _now.month + monthOffset, day));

  void _seed() {
    _suppliers.addAll(const [
      Supplier(id: 1, name: 'Metro', city: 'Nanterre', email: 'pro@metro.exemple', siret: '39931551700033', vatNumber: 'FR12399315517'),
      Supplier(id: 2, name: 'Primeurs du Marché', city: 'Paris', siret: '12345678900012'),
      Supplier(id: 3, name: 'Cave des Halles', city: 'Paris', email: 'contact@cave.exemple'),
      Supplier(id: 4, name: 'Énergie Ville', city: 'Paris'),
    ]);
    ExpenseDetail e(
      int id,
      String num,
      int sup,
      String cat,
      String date,
      ExpenseStatus st,
      List<ExpenseItem> items, {
      bool receipt = true,
      String? due,
      String? paid,
      PaymentMethod? pm,
      String? ref,
    }) {
      final ht = items.fold<double>(0, (s, i) => s + i.totalHt);
      final tva = items.fold<double>(0, (s, i) => s + i.totalHt * i.taxRate / 100);
      return ExpenseDetail(
        id: id,
        number: num,
        status: st,
        supplierName: _suppliers.firstWhere((s) => s.id == sup).name,
        supplierId: sup,
        category: cat,
        purchaseDate: date,
        dueDate: due,
        paidAt: paid,
        invoiceReference: ref ?? 'F-$id',
        hasReceipt: receipt,
        subtotal: _r(ht),
        tax: _r(tva),
        total: _r(ht + tva),
        paymentMethod: pm,
        items: _ids(id, items),
      );
    }

    const tomates = ExpenseItem(name: 'Tomates grappe', quantity: 12, unit: 'kg', unitPrice: 2.4, taxRate: 5.5, totalHt: 28.8);
    const tomatesAvant = ExpenseItem(name: 'Tomates grappe', quantity: 12, unit: 'kg', unitPrice: 2.0, taxRate: 5.5, totalHt: 24);
    const farine = ExpenseItem(name: 'Farine T55', quantity: 25, unit: 'kg', unitPrice: 0.9, taxRate: 5.5, totalHt: 22.5);
    const vin = ExpenseItem(name: 'Côtes du Rhône', quantity: 24, unit: 'bt', unitPrice: 6.2, taxRate: 20, totalHt: 148.8, category: 'boissons');
    const boites = ExpenseItem(name: 'Boîtes kraft', quantity: 4, unit: 'colis', unitPrice: 18, taxRate: 20, totalHt: 72, category: 'emballages');
    const elec = ExpenseItem(name: 'Électricité', quantity: 1, unitPrice: 412.5, taxRate: 20, totalHt: 412.5);
    _expenses.addAll([
      e(1, 'DEP-2026-0101', 1, 'ingredients', _d(2), ExpenseStatus.payee, [farine, vin, boites], paid: _d(3), pm: PaymentMethod.carte, ref: 'M-7781'),
      e(2, 'DEP-2026-0102', 2, 'ingredients', _d(4), ExpenseStatus.enAttente, [tomates], receipt: false, due: _d(20), ref: 'P-118'),
      e(3, 'DEP-2026-0103', 3, 'boissons', _d(6), ExpenseStatus.enAttente, [vin], due: _d(28), ref: 'C-44'),
      e(4, 'DEP-2026-0104', 4, 'Divers', _d(8), ExpenseStatus.payee, [elec], paid: _d(10), pm: PaymentMethod.virement, ref: 'E-2211'),
      e(5, 'DEP-2026-0091', 1, 'ingredients', _d(15, -1), ExpenseStatus.payee, [farine], paid: _d(16, -1), pm: PaymentMethod.carte),
      e(6, 'DEP-2026-0092', 3, 'boissons', _d(20, -1), ExpenseStatus.enAttente, [vin], due: _d(1), ref: 'C-31'),
      e(7, 'DEP-2026-0093', 4, 'energie', _d(9, -1), ExpenseStatus.payee, [elec], paid: _d(12, -1), pm: PaymentMethod.virement),
      for (final (k, m) in const [(0, -2), (1, -3), (2, -4), (3, -5)]) ...[
        e(
          20 + k * 3,
          'DEP-2026-00${70 - k * 5}',
          1,
          'ingredients',
          _d(5, m),
          ExpenseStatus.payee,
          [farine, vin, if (k.isEven) boites],
          paid: _d(6, m),
          pm: PaymentMethod.carte,
        ),
        e(
          21 + k * 3,
          'DEP-2026-00${71 - k * 5}',
          2,
          'ingredients',
          _d(12, m),
          ExpenseStatus.payee,
          [tomatesAvant, if (k < 2) tomatesAvant],
          paid: _d(14, m),
          pm: PaymentMethod.virement,
        ),
        e(22 + k * 3, 'DEP-2026-00${72 - k * 5}', 4, 'energie', _d(9, m), ExpenseStatus.payee, [elec], paid: _d(11, m), pm: PaymentMethod.virement),
      ],
    ]);
  }

  static double _r(double v) => (v * 100).roundToDouble() / 100;

  ExpenseDetail _find(int id) =>
      _expenses.firstWhere((e) => e.id == id, orElse: () => throw McpException('Dépense introuvable dans ce restaurant.', status: 404));

  ExpenseRow _row(ExpenseDetail d) => ExpenseRow(
    id: d.id,
    number: d.number,
    supplierName: d.supplierName,
    supplierId: d.supplierId,
    invoiceReference: d.invoiceReference,
    status: d.status,
    category: d.category,
    purchaseDate: d.purchaseDate,
    dueDate: d.dueDate,
    paidAt: d.paidAt,
    paymentMethod: d.paymentMethod,
    totalHt: d.subtotal,
    totalTva: d.tax,
    total: d.total,
    hasReceipt: d.hasReceipt,
  );

  Category? _cat(String? key) {
    for (final g in _groupes) {
      for (final c in g.$3) {
        if (c.$1 == key) return Category(key: c.$1, label: c.$2, account: c.$3);
      }
    }
    return null;
  }

  Future<T> _wait<T>(T v) => Future.delayed(const Duration(milliseconds: 250), () => v);

  @override
  Future<List<Establishment>> listEstablishments() => _wait(const [Establishment(id: 0, name: 'Le Bistrot du Marché (démo)', city: 'Paris')]);

  @override
  Future<ExpensePage> listExpenses(ExpenseFilter f, {String? cursor, int limit = 30}) {
    final q = (f.search ?? '').toLowerCase();
    final list =
        _expenses
            .where((e) => f.status == null || e.status == f.status)
            .where((e) => f.hasReceipt == null || e.hasReceipt == f.hasReceipt)
            .where((e) => f.supplierId == null || e.supplierId == f.supplierId)
            .where((e) => q.isEmpty || '${e.number} ${e.supplierName} ${e.invoiceReference}'.toLowerCase().contains(q))
            .toList()
          ..sort((a, b) => (b.purchaseDate ?? '').compareTo(a.purchaseDate ?? ''));
    return _wait(ExpensePage(items: list.take(limit).map(_row).toList()));
  }

  @override
  Future<ExpenseDetail> getExpense(int id) => _wait(_find(id));

  @override
  Future<ExpenseStats> stats({required String month, String groupBy = 'category'}) =>
      _wait(_stats(_expenses.where((e) => (e.purchaseDate ?? '').startsWith(month)).toList(), groupBy));

  @override
  Future<ExpenseStats> statsRange({required String dateFrom, required String dateTo, String groupBy = 'month'}) => _wait(
    _stats(
      _expenses.where((e) {
        final d = (e.purchaseDate ?? '');
        return d.compareTo(dateFrom) >= 0 && d.compareTo(dateTo) <= 0;
      }).toList(),
      groupBy,
    ),
  );

  ExpenseStats _stats(List<ExpenseDetail> list, String groupBy) {
    final total = list.fold<double>(0, (s, e) => s + e.total);
    final groups = <String, StatsGroup>{};
    for (final e in list) {
      final cat = _cat(e.category);
      final (key, label) = switch (groupBy) {
        'supplier' => ('${e.supplierId ?? 'aucun'}', e.supplierName ?? 'Sans fournisseur'),
        'month' => ((e.purchaseDate ?? '').substring(0, 7), (e.purchaseDate ?? '').substring(0, 7)),
        _ => (e.category ?? 'a_choisir', cat?.label ?? '${e.category} (à reclasser)'),
      };
      final g =
          groups[key] ??
          StatsGroup(key: key, label: label, account: groupBy == 'category' ? (cat?.account ?? '606800') : null, ht: 0, ttc: 0, count: 0, sharePct: 0);
      groups[key] = g.copyWith(ht: _r(g.ht + e.subtotal), ttc: _r(g.ttc + e.total), count: g.count + 1);
    }
    final gl = groups.values.map((g) => g.copyWith(sharePct: total == 0 ? 0 : _r(g.ttc / total * 100))).toList()
      ..sort((a, b) => groupBy == 'month' ? a.key.compareTo(b.key) : b.ttc.compareTo(a.ttc));
    return ExpenseStats(
      count: list.length,
      totalHt: _r(list.fold(0, (s, e) => s + e.subtotal)),
      totalTva: _r(list.fold(0, (s, e) => s + e.tax)),
      totalTtc: _r(total),
      paidTtc: _r(list.where((e) => e.status == ExpenseStatus.payee).fold(0, (s, e) => s + e.total)),
      toPayTtc: _r(list.where((e) => e.status == ExpenseStatus.enAttente).fold(0, (s, e) => s + e.total)),
      missingReceipts: list.where((e) => !e.hasReceipt).length,
      groups: gl,
      vat: _vat(list),
    );
  }

  VatSummary _vat(List<ExpenseDetail> list) {
    final base = <double, double>{};
    for (final e in list) {
      for (final i in e.items) {
        base[i.taxRate] = (base[i.taxRate] ?? 0) + i.totalHt;
      }
    }
    final rates = base.keys.toList()..sort((a, b) => b.compareTo(a));
    final lines = [for (final r in rates) VatLine(rate: r, baseHt: _r(base[r]!), vat: _r(base[r]! * r / 100))];
    return VatSummary(
      lines: lines,
      total: _r(lines.fold(0, (s, l) => s + l.vat)),
      notAttached: _r(list.where((e) => !e.hasReceipt).fold(0, (s, e) => s + e.tax)),
    );
  }

  @override
  Future<List<PriceAlert>> priceAlerts({int months = 6, double thresholdPct = 5}) {
    final sorted = [..._expenses]..sort((a, b) => (a.purchaseDate ?? '').compareTo(b.purchaseDate ?? ''));
    final last = <String, (ExpenseDetail, ExpenseItem)>{};
    final prev = <String, (ExpenseDetail, ExpenseItem)>{};
    for (final e in sorted) {
      for (final i in e.items) {
        final k = '${e.supplierId}|${i.name.toLowerCase()}|${i.unit}';
        if (last[k] != null && last[k]!.$1.id != e.id) prev[k] = last[k]!;
        last[k] = (e, i);
      }
    }
    final out = <PriceAlert>[];
    for (final k in prev.keys) {
      final (pe, pi) = prev[k]!;
      final (le, li) = last[k]!;
      final pct = _r((li.unitPrice - pi.unitPrice) / pi.unitPrice * 100);
      if (pct < thresholdPct) continue;
      out.add(
        PriceAlert(
          product: li.name,
          unit: li.unit,
          supplierId: le.supplierId ?? 0,
          supplierName: le.supplierName ?? '',
          before: pi.unitPrice,
          after: li.unitPrice,
          beforeDate: pe.purchaseDate,
          afterDate: le.purchaseDate,
          changePct: pct,
          impact: _r((li.unitPrice - pi.unitPrice) * li.quantity),
          expenseId: le.id,
        ),
      );
    }
    return _wait(out..sort((a, b) => b.changePct.compareTo(a.changePct)));
  }

  @override
  Future<SalesRatio> salesRatio(String month) {
    // Ventes FICTIVES de la démo : 4 200 € HT ce mois-ci, 3 900 € HT le mois précédent.
    double achats(String m, {bool matiere = false}) => _expenses
        .where((e) => (e.purchaseDate ?? '').startsWith(m) && (!matiere || const ['ingredients', 'boissons', 'emballages'].contains(e.category)))
        .fold(0, (s, e) => s + e.subtotal);
    const ventes = 4200.0, ventesAvant = 3900.0;
    final avant = Fmt.moisPrecedent(month);
    return _wait(
      SalesRatio(
        salesHt: ventes,
        purchasesHt: _r(achats(month)),
        foodPurchasesHt: _r(achats(month, matiere: true)),
        purchasesPct: _r(achats(month) / ventes * 100),
        foodPct: _r(achats(month, matiere: true) / ventes * 100),
        previousPurchasesPct: _r(achats(avant) / ventesAvant * 100),
        previousFoodPct: _r(achats(avant, matiere: true) / ventesAvant * 100),
      ),
    );
  }

  @override
  Future<String> receiptLink(int expenseId) {
    if (!_find(expenseId).hasReceipt) throw McpException('Aucune facture jointe à cette dépense.', status: 404);
    throw McpException('En mode démo, les factures ne s\'ouvrent pas : connectez-vous pour voir les vôtres.', status: 409);
  }

  void _replace(ExpenseDetail d) => _expenses[_expenses.indexWhere((e) => e.id == d.id)] = d;

  @override
  Future<WriteResult> attachReceipt(int expenseId, {List<InvoicePage>? pages, String? scanId, bool confirm = false}) {
    final d = _find(expenseId);
    if (d.hasReceipt && !confirm) {
      return _wait(const WriteResult(applied: false, message: 'Cette dépense a déjà une pièce jointe.'));
    }
    _replace(d.copyWith(hasReceipt: true));
    return _wait(WriteResult(applied: true, message: 'Facture jointe à la dépense ${d.number}.'));
  }

  @override
  Future<WriteResult> updateExpense(int id, Map<String, dynamic> c, {bool confirm = false}) {
    final d = _find(id);
    final st = c.containsKey('status') ? ExpenseStatus.parse(c['status']) : d.status;
    final after = d.copyWith(
      status: st,
      paidAt: st == ExpenseStatus.payee ? (c['paid_at'] as String? ?? d.paidAt ?? Fmt.iso(_now)) : null,
      paymentMethod: c.containsKey('payment_method') ? PaymentMethod.parse(c['payment_method']) : d.paymentMethod,
      category: c.containsKey('category') ? c['category'] as String? : d.category,
      invoiceReference: c['supplier_invoice_reference'] as String? ?? d.invoiceReference,
    );
    if (!confirm) return _wait(const WriteResult(applied: false, message: 'Aperçu : rien n\'est encore changé.'));
    _replace(after);
    return _wait(WriteResult(applied: true, message: 'Dépense ${d.number} mise à jour.'));
  }

  @override
  Future<WriteResult> deleteExpense(int id, {bool confirm = false}) {
    final d = _find(id);
    if (!confirm) {
      return _wait(const WriteResult(applied: false, message: 'La dépense, ses lignes et sa facture jointe seront supprimées définitivement.'));
    }
    _expenses.removeWhere((e) => e.id == id);
    return _wait(WriteResult(applied: true, message: 'Dépense ${d.number} supprimée.'));
  }

  @override
  Future<ScanPreview> scanInvoice(List<InvoicePage> pages) {
    if (pages.isEmpty) throw McpException('Ajoutez au moins une page.', status: 422);
    final id = 'scan_demo_${++_scan}';
    const lines = [
      ExpenseItem(name: 'Courgettes', quantity: 6, unit: 'kg', unitPrice: 2.1, taxRate: 5.5, totalHt: 12.6, category: 'ingredients'),
      ExpenseItem(name: 'Herbes fraîches', quantity: 3, unit: 'botte', unitPrice: 1.5, taxRate: 5.5, totalHt: 4.5, category: 'ingredients'),
      ExpenseItem(name: 'Sacs kraft', quantity: 1, unit: 'colis', unitPrice: 12, taxRate: 20, totalHt: 12, category: 'emballages'),
    ];
    final p = ScanPreview(
      scanId: id,
      expiresAt: DateTime.now().add(const Duration(hours: 2)),
      supplier: const ScanSupplier(existingId: 2, existingName: 'Primeurs du Marché', matchedBy: 'siret', name: 'Primeurs du Marché', siret: '12345678900012'),
      invoiceNumber: 'P-${120 + _scan}',
      purchaseDate: Fmt.iso(_now),
      dueDate: Fmt.iso(_now.add(const Duration(days: 30))),
      lines: lines,
      ht: 29.1,
      tva: 3.34,
      ttc: 32.44,
      byRate: const [VatRate(rate: 5.5, ht: 17.1, tva: 0.94), VatRate(rate: 20, ht: 12, tva: 2.4)],
      readTtc: 32.44,
      warnings: const [],
      category: 'ingredients',
      categoryLabel: 'Denrées alimentaires',
      categoryReason: 'Vos factures de ce fournisseur sont rangées ainsi',
      pages: pages.length,
    );
    _scans[id] = p;
    return Future.delayed(const Duration(milliseconds: 900), () => p);
  }

  /// Identifiant de ligne de la démo : dépense × 100 + rang.
  static List<ExpenseItem> _ids(int expenseId, List<ExpenseItem> items) => [for (var i = 0; i < items.length; i++) items[i].copyWith(id: expenseId * 100 + i)];

  static const _fiches = [
    IngredientSuggestion(id: 1, name: 'Tomate', unit: 'kg', pricePerUnit: 2.2, priceUnit: 'kg'),
    IngredientSuggestion(id: 2, name: 'Farine T55', unit: 'kg', pricePerUnit: 0.85, priceUnit: 'kg'),
    IngredientSuggestion(id: 3, name: 'Courgette', unit: 'kg', pricePerUnit: 1.9, priceUnit: 'kg'),
    IngredientSuggestion(id: 4, name: 'Herbes fraîches', unit: 'botte', pricePerUnit: 1.4, priceUnit: 'unité'),
  ];

  @override
  Future<LineLink> linkLineToIngredient(
    int itemId, {
    int? ingredientId,
    bool unlink = false,
    double? ingredientQuantity,
    bool updatePrice = false,
    bool confirm = false,
  }) {
    final e = _find(itemId ~/ 100);
    final idx = e.items.indexWhere((i) => i.id == itemId);
    if (idx < 0) throw McpException('Ligne de dépense introuvable dans ce restaurant.', status: 404);
    final ligne = e.items[idx];
    final actuelle = _fiches.where((f) => f.id == ligne.ingredientId).firstOrNull;
    if (ingredientId == null && !unlink) {
      final mot = ligne.name.toLowerCase().split(' ').first.replaceAll(RegExp(r's$'), '');
      final proches = _fiches.where((f) => f.name.toLowerCase().contains(mot) || mot.contains(f.name.toLowerCase().split(' ').first)).toList();
      return _wait(
        LineLink(suggestions: proches.isEmpty ? _fiches : proches, linkedId: actuelle?.id, linkedName: actuelle?.name, message: 'Choisissez la fiche.'),
      );
    }
    final fiche = unlink
        ? null
        : _fiches.firstWhere((f) => f.id == ingredientId, orElse: () => throw McpException('Fiche ingrédient introuvable dans ce restaurant.', status: 404));
    double? prix;
    String? motif;
    if (fiche != null) {
      final memeUnite = (ligne.unit ?? '').toLowerCase() == (fiche.unit ?? '').toLowerCase();
      if (ingredientQuantity != null && ingredientQuantity > 0) {
        prix = ligne.unitPrice / ingredientQuantity;
      } else if (memeUnite) {
        prix = ligne.unitPrice;
      } else {
        motif = 'Indiquez combien de ${fiche.unit ?? 'unités'} contient 1 ${ligne.unit ?? 'unité'}.';
      }
    }
    if (updatePrice && fiche != null && prix == null) throw McpException(motif ?? 'Prix impossible à calculer.', status: 422);
    if (!confirm) {
      return _wait(
        LineLink(
          linkedId: actuelle?.id,
          linkedName: actuelle?.name,
          oldPrice: fiche?.pricePerUnit,
          newPrice: prix,
          priceUnit: fiche?.priceUnit,
          priceReason: motif,
          message: 'Aperçu.',
        ),
      );
    }
    final items = [...e.items];
    items[idx] = ligne.copyWith(ingredientId: fiche?.id, ingredientQuantity: ingredientQuantity);
    _replace(e.copyWith(items: items));
    return _wait(
      LineLink(
        applied: true,
        linkedId: fiche?.id,
        linkedName: fiche?.name,
        oldPrice: fiche?.pricePerUnit,
        newPrice: prix,
        priceUnit: fiche?.priceUnit,
        message: fiche == null ? 'Ligne déliée.' : 'Ligne reliée à « ${fiche.name} »${updatePrice ? ', prix de la fiche mis à jour' : ''}.',
      ),
    );
  }

  @override
  Future<ScanPreview> importEInvoice(InvoicePage file) {
    if (file.isPdf) throw McpException('Ce PDF ne contient pas de facture électronique : il sera lu comme une photo.', status: 422);
    return scanInvoice([file]);
  }

  @override
  Future<WriteResult> saveScanned(String scanId, Map<String, dynamic> c, {bool confirm = false}) {
    final p = _scans[scanId];
    if (p == null) throw McpException('Lecture expirée : reprenez la photo.', status: 404);
    final number = c['invoice_number'] as String? ?? p.invoiceNumber;
    if (_expenses.any((e) => e.supplierId == p.supplier.existingId && e.invoiceReference == number)) {
      throw McpException('Cette facture est déjà enregistrée pour ce fournisseur.', status: 422);
    }
    if (!confirm) return _wait(const WriteResult(applied: false, message: 'Aperçu : la dépense sera créée avec sa facture jointe.'));
    final items = c['items'] is List ? (c['items'] as List).whereType<Map>().map((m) => ExpenseItem.fromJson(Map<String, dynamic>.from(m))).toList() : p.lines;
    final id = ++_nextId;
    final ht = items.fold<double>(0, (s, i) => s + i.totalHt);
    final tva = items.fold<double>(0, (s, i) => s + i.totalHt * i.taxRate / 100);
    _expenses.add(
      ExpenseDetail(
        id: id,
        number: 'DEP-2026-$id',
        status: ExpenseStatus.parse(c['status']),
        supplierName: p.supplier.existingName,
        supplierId: p.supplier.existingId,
        category: c['category'] as String? ?? p.category,
        purchaseDate: c['purchase_date'] as String? ?? p.purchaseDate,
        dueDate: p.dueDate,
        invoiceReference: number,
        hasReceipt: true,
        subtotal: _r(ht),
        tax: _r(tva),
        total: _r(ht + tva),
        items: _ids(id, items),
      ),
    );
    _scans.remove(scanId);
    return _wait(WriteResult(applied: true, message: 'Dépense DEP-2026-$id créée, facture jointe.', data: {'expense_id': id}));
  }

  @override
  Future<List<Supplier>> listSuppliers({String? name}) =>
      _wait(_suppliers.where((s) => name == null || s.name.toLowerCase().contains(name.toLowerCase())).toList());

  @override
  Future<Supplier> getSupplier(int id) =>
      _wait(_suppliers.firstWhere((s) => s.id == id, orElse: () => throw McpException('Fournisseur introuvable.', status: 404)));

  @override
  Future<List<SupplierProduct>> supplierProducts(int id) => _wait(
    id == 1
        ? const [
            SupplierProduct(id: 1, name: 'Farine T55', packaging: 'Sac de 25 kg', packagePrice: 22.5, unitPrice: 0.9, unit: 'kg'),
            SupplierProduct(id: 2, name: 'Huile de tournesol', packaging: 'Bidon de 10 L', packagePrice: 21, unitPrice: 2.1, unit: 'L'),
          ]
        : const [],
  );

  @override
  Future<int> createSupplier(Map<String, dynamic> f) {
    final id = _suppliers.map((s) => s.id).fold(0, (a, b) => a > b ? a : b) + 1;
    _suppliers.add(Supplier.fromJson({...f, 'id': id}));
    return _wait(id);
  }

  @override
  Future<WriteResult> updateSupplier(int id, Map<String, dynamic> f, {bool confirm = false}) async {
    final s = await getSupplier(id);
    if (!confirm) return const WriteResult(applied: false, message: 'Aperçu : rien n\'est encore changé.');
    _suppliers[_suppliers.indexOf(s)] = s.copyWith(
      name: f['name'] as String? ?? s.name,
      siret: f.containsKey('siret') ? f['siret'] as String? : s.siret,
      vatNumber: f.containsKey('vat_number') ? f['vat_number'] as String? : s.vatNumber,
      email: f.containsKey('email') ? f['email'] as String? : s.email,
      phone: f.containsKey('tel') ? f['tel'] as String? : s.phone,
    );
    return WriteResult(applied: true, message: 'Fournisseur « ${s.name} » mis à jour.');
  }

  @override
  Future<List<CategoryGroup>> categories() => _wait([
    for (final g in _groupes)
      CategoryGroup(
        key: g.$1,
        label: g.$2,
        categories: [for (final c in g.$3) Category(key: c.$1, label: c.$2, account: c.$3)],
      ),
  ]);

  List<Missing> _manque(ExpenseDetail e) {
    final s = _suppliers.where((x) => x.id == e.supplierId).firstOrNull;
    return [
      if (!e.hasReceipt) const Missing(key: 'piece', text: 'Facture non jointe (photo ou PDF)', blocking: true),
      if (_cat(e.category) == null) Missing(key: 'categorie', text: 'Catégorie « ${e.category} » à reclasser', blocking: true),
      if (s != null && s.siret == null && s.vatNumber == null) const Missing(key: 'siret', text: 'SIRET ou n° de TVA du fournisseur', blocking: false),
      if (e.status == ExpenseStatus.payee && e.paymentMethod == null) const Missing(key: 'paiement', text: 'Moyen de paiement', blocking: false),
    ];
  }

  @override
  Future<AccountantCheck> checkForAccountant(String month) {
    final list = _expenses.where((e) => (e.purchaseDate ?? '').startsWith(month)).toList();
    final rows = <CheckRow>[];
    final par = <String, AccountTotal>{};
    for (final e in list) {
      final m = _manque(e);
      if (m.isNotEmpty) {
        rows.add(CheckRow(expenseId: e.id, number: e.number, date: e.purchaseDate, supplier: e.supplierName, ttc: e.total, category: e.category, missing: m));
      }
      final c = _cat(e.category);
      final acc = c?.account ?? '606800';
      final t = par[acc] ?? AccountTotal(account: acc, label: c?.label ?? 'Autres achats — à ventiler', ht: 0, count: 0);
      par[acc] = t.copyWith(ht: _r(t.ht + e.subtotal), count: t.count + 1);
    }
    return _wait(
      AccountantCheck(
        month: month,
        ready: list.length - rows.length,
        toComplete: rows.length,
        blocking: rows.where((r) => r.missing.any((m) => m.blocking)).length,
        rows: rows,
        byAccount: par.values.toList(),
        note: 'Comptes proposés par défaut : à valider avec votre expert-comptable.',
      ),
    );
  }

  @override
  Future<CategorizeResult> categorize(String month, {bool confirm = false, Map<int, String>? assign}) {
    final todo = _expenses.where((e) => (e.purchaseDate ?? '').startsWith(month) && _cat(e.category) == null).toList();
    final props = [
      for (final e in todo)
        CategoryProposal(
          expenseId: e.id,
          number: e.number,
          supplier: e.supplierName,
          current: e.category,
          proposed: assign?[e.id] ?? (e.supplierName == 'Énergie Ville' ? 'energie' : null),
          reason: assign?[e.id] != null ? 'Choisie par vous' : 'Fournisseur reconnu (« énergie »)',
          confidence: 'moyenne',
        ),
    ];
    final ok = props.where((p) => p.proposed != null).toList();
    if (!confirm) {
      return _wait(
        CategorizeResult(applied: false, proposals: props, withoutProposal: props.length - ok.length, message: '${ok.length} dépense(s) à reclasser.'),
      );
    }
    for (final p in ok) {
      _replace(_find(p.expenseId).copyWith(category: p.proposed));
    }
    return _wait(CategorizeResult(applied: true, proposals: ok, withoutProposal: 0, message: '${ok.length} dépense(s) reclassée(s).'));
  }

  @override
  Future<WriteResult> sendToAccountant(String month, {bool confirm = false}) {
    if (!confirm) {
      return _wait(
        const WriteResult(
          applied: false,
          message: 'Le paquet du mois partira à cabinet@exemple.fr (adresse fictive de la démo).',
          data: {'destinataire': 'cabinet@exemple.fr'},
        ),
      );
    }
    return _wait(const WriteResult(applied: true, message: 'En mode démo, rien n\'est envoyé : connectez-vous pour envoyer vos achats.'));
  }
}
