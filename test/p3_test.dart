import 'package:flutter_test/flutter_test.dart';
import 'package:foodeatup_depense/core/mcp_client.dart';
import 'package:foodeatup_depense/core/mcp_error.dart';
import 'package:foodeatup_depense/data/expenses_api.dart';
import 'package:foodeatup_depense/data/expenses_api_demo.dart';
import 'package:foodeatup_depense/data/expenses_api_mcp.dart';

class _Jetons implements TokenProvider {
  @override
  Future<String?> accessToken() async => 'jeton';

  @override
  Future<bool> refresh() async => false;
}

/// Client qui rend des réponses écrites à la forme de celles du serveur (McpDepenseAppToolRegistry).
class _Client extends McpClient {
  _Client(this.reponses) : super(tokens: _Jetons());

  final Map<String, Map<String, dynamic>> reponses;
  final calls = <(String, Map<String, dynamic>)>[];

  @override
  Future<Map<String, dynamic>> call(String tool, Map<String, dynamic> arguments) async {
    calls.add((tool, arguments));
    return reponses[tool] ?? (throw StateError(tool));
  }
}

void main() {
  test('relier une ligne : propositions, aperçu du prix, déliaison', () async {
    final c = _Client({
      'link_expense_line_to_ingredient': {
        'expense_item_id': 41,
        'actuellement_reliee_a': {'ingredient_id': 3, 'name': 'Tomate'},
        'suggestions': [
          {'ingredient_id': 3, 'name': 'Tomate', 'unit': 'kg', 'price_per_unit': 2.2, 'price_unit': 'kg', 'score': 92},
        ],
        'prix': {'ancien': 2.2, 'nouveau': 2.4, 'par': 'kg', 'motif': null},
        'applied': false,
        'message': 'Aperçu',
      },
    });
    final api = ExpensesApiMcp(c, establishmentId: 7);
    final l = await api.linkLineToIngredient(41);
    expect(l.suggestions.single.name, 'Tomate');
    expect(l.linkedName, 'Tomate');
    expect(l.newPrice, 2.4);
    expect(c.calls.last.$2.containsKey('ingredient_id'), isFalse);

    await api.linkLineToIngredient(41, ingredientId: 3, ingredientQuantity: 5, updatePrice: true, confirm: true);
    expect(c.calls.last.$2, {
      'expense_item_id': 41,
      'ingredient_id': 3,
      'ingredient_quantity': 5.0,
      'update_price': true,
      'confirm': true,
      'establishment_id': 7,
    });

    await api.linkLineToIngredient(41, unlink: true);
    expect(c.calls.last.$2.containsKey('ingredient_id'), isTrue);
    expect(c.calls.last.$2['ingredient_id'], isNull);
  });

  test('facture électronique : PDF ou XML envoyé en base64', () async {
    final c = _Client({
      'import_e_invoice': {
        'scan_id': 'scan_1',
        'fournisseur': {'name': 'Primeur'},
        'lignes': [],
        'totaux_calcules': {'ht': 10, 'tva': 2, 'ttc': 12},
        'avertissements': [],
      },
    });
    final api = ExpensesApiMcp(c, establishmentId: 7);
    final p = await api.importEInvoice(const InvoicePage(bytes: [1, 2, 3], isPdf: true));
    expect(p.scanId, 'scan_1');
    expect(c.calls.last.$2.containsKey('pdf_base64'), isTrue);
    await api.importEInvoice(const InvoicePage(bytes: [60, 63], isPdf: false));
    expect(c.calls.last.$2.containsKey('xml_base64'), isTrue);
  });

  test('démo : une ligne se relie, le PDF sans XML retombe sur la lecture photo', () async {
    final api = ExpensesApiDemo();
    final page = await api.listExpenses(const ExpenseFilter());
    final d = await api.getExpense(page.items.first.id);
    final ligne = d.items.first;
    expect(ligne.id, isNotNull);
    final props = await api.linkLineToIngredient(ligne.id!);
    expect(props.suggestions, isNotEmpty);
    final r = await api.linkLineToIngredient(ligne.id!, ingredientId: props.suggestions.first.id, confirm: true);
    expect(r.applied, isTrue);
    expect((await api.getExpense(d.id)).items.first.ingredientId, props.suggestions.first.id);

    expect(() => api.importEInvoice(const InvoicePage(bytes: [1], isPdf: true)), throwsA(isA<McpException>().having((e) => e.status, 'status', 422)));
  });
}
