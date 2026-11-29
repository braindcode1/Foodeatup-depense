import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodeatup_depense/core/reminders.dart';
import 'package:foodeatup_depense/data/models.dart';
import 'package:foodeatup_depense/features/scanner/lot_factures.dart';

ExpenseRow row(int id, String? due) =>
    ExpenseRow(id: id, number: 'DEP-$id', status: ExpenseStatus.enAttente, dueDate: due, totalHt: 10, totalTva: 2, total: 12, hasReceipt: true);

ScanPreview preview(String id) =>
    ScanPreview(scanId: id, supplier: const ScanSupplier(), lines: const [], ht: 0, tva: 0, ttc: 0, byRate: const [], warnings: const [], pages: 1);

void main() {
  test('un rappel à 9 h la veille, seulement pour les échéances à venir', () {
    final now = DateTime(2026, 11, 29, 10);
    final plan = const ReminderPlanner().plan([row(1, '2026-12-05'), row(2, '2026-11-29'), row(3, null), row(4, '2026-11-30')], now);
    expect(plan.map((e) => e.$1.id), [1]);
    expect(plan.single.$2, DateTime(2026, 12, 4, 9));
  });

  test('une pile de factures se vérifie une par une, puis donne son bilan', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(lotFacturesProvider.notifier);
    n.commencer([preview('a'), preview('b'), preview('c')], echecs: 1);
    expect(c.read(lotFacturesProvider)!.courante!.scanId, 'a');
    expect(n.avancer(enregistree: true)!.scanId, 'b');
    expect(n.avancer(enregistree: false)!.scanId, 'c');
    expect(n.avancer(enregistree: true), isNull);
    final fin = c.read(lotFacturesProvider)!;
    expect((fin.enregistrees, fin.passees, fin.echecs, fin.fini), (2, 1, 1, true));
  });
}
