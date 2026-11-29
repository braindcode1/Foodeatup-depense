import 'package:flutter_test/flutter_test.dart';
import 'package:foodeatup_depense/data/expenses_api.dart';
import 'package:foodeatup_depense/data/expenses_api_mcp.dart';
import 'package:foodeatup_depense/data/models.dart';

import 'support/fixtures.dart';

/// Les modèles lisent les VRAIES réponses du serveur (enregistrées le 29/11/2026).
void main() {
  final client = FixtureClient({
    'list_my_establishments': 'list_my_establishments',
    'list_expenses': 'list_expenses',
    'get_expense': 'get_expense',
    'expense_stats': 'expense_stats',
    'get_expense_receipt_link': 'get_expense_receipt_link',
    'list_suppliers': 'list_suppliers',
    'get_supplier': 'get_supplier',
    'list_supplier_products': 'list_supplier_products',
    'create_supplier': 'create_supplier',
    'update_supplier': 'update_supplier_preview',
    'update_expense': 'update_expense_preview',
    'delete_expense': 'delete_expense_preview',
    'list_expense_categories': 'list_expense_categories',
    'check_expenses_for_accountant': 'check_expenses_for_accountant',
    'categorize_expenses': 'categorize_expenses_preview',
    'scan_expense_invoice': 'scan_expense_invoice',
    'save_scanned_expense': 'save_scanned_expense_preview',
    'send_expenses_to_accountant': 'send_expenses_to_accountant_preview',
  });
  final api = ExpensesApiMcp(client, establishmentId: 7);

  test('restaurants', () async {
    final list = await api.listEstablishments();
    expect(list, isNotEmpty);
    expect(list.first.name, isNotEmpty);
  });

  test('chaque appel porte le restaurant choisi', () async {
    await api.listExpenses(const ExpenseFilter());
    expect(client.calls.last.$2['establishment_id'], 7);
  });

  test('dépenses, détail, statistiques', () async {
    final page = await api.listExpenses(const ExpenseFilter(status: ExpenseStatus.enAttente));
    expect(page.items, isNotEmpty);
    expect(page.items.first.number, isNotEmpty);
    final d = await api.getExpense(page.items.first.id);
    expect(d.items, isNotEmpty);
    expect(d.total, greaterThan(0));
    final s = await api.stats(month: '2026-11');
    expect(s.groups, isNotEmpty);
    expect(await api.receiptLink(d.id), contains('/mcp/export/'));
  });

  test('fournisseurs', () async {
    final list = await api.listSuppliers();
    expect(list, isNotEmpty);
    final s = await api.getSupplier(list.first.id);
    expect(s.name, isNotEmpty);
    await api.supplierProducts(s.id);
    expect(client.calls.last.$2['fournisseur_id'], s.id);
    expect(await api.createSupplier({'name': 'Test'}), greaterThan(0));
    final w = await api.updateSupplier(s.id, {'siret': '12345678901234'});
    expect(w.applied, isFalse);
  });

  test('aperçu avant toute écriture, rien sans confirm', () async {
    expect((await api.updateExpense(1, {'status': 'payee'})).applied, isFalse);
    expect(client.calls.last.$2.containsKey('confirm'), isFalse);
    expect((await api.deleteExpense(1)).applied, isFalse);
    await api.deleteExpense(1, confirm: true);
    expect(client.calls.last.$2['confirm'], true);
  });

  test('catégories et contrôle du comptable', () async {
    final groups = await api.categories();
    expect(groups.expand((g) => g.categories).where((c) => c.account.isNotEmpty), isNotEmpty);
    final c = await api.checkForAccountant('2026-11');
    expect(c.total, c.ready + c.toComplete);
    final r = await api.categorize('2026-11');
    expect(r.applied, isFalse);
    final send = await api.sendToAccountant('2026-11');
    expect(send.applied, isFalse);
    expect(client.calls.last.$2['month'], '2026-11');
  });

  test('lecture d\'une facture puis aperçu de l\'enregistrement', () async {
    final p = await api.scanInvoice([
      const InvoicePage(bytes: [1, 2, 3], isPdf: false),
    ]);
    expect(p.scanId, isNotEmpty);
    expect(p.lines, isNotEmpty);
    expect(p.ttc, greaterThan(0));
    final w = await api.saveScanned(p.scanId, {'invoice_number': 'F1'});
    expect(w.applied, isFalse);
  });
}
