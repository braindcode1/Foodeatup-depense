import 'package:flutter_test/flutter_test.dart';
import 'package:foodeatup_depense/core/mcp_client.dart';
import 'package:foodeatup_depense/core/mcp_error.dart';

import 'support/fixtures.dart';

void main() {
  test('le texte JSON de la réponse devient les données', () {
    final d = McpClient.decode(200, fixture('list_expenses'));
    expect(d['data'], isA<List>());
  });

  test('une erreur du serveur garde son statut et un message en français', () {
    expect(
      () => McpClient.decode(200, fixture('save_scanned_expense_doublon')),
      throwsA(isA<McpException>().having((e) => e.status, 'status', 422).having((e) => e.message, 'message', contains('déjà enregistrée'))),
    );
  });

  test('un message technique n\'est jamais montré', () {
    try {
      McpClient.decode(200, fixture('erreur_introuvable'));
      fail('aurait dû lever');
    } on McpException catch (e) {
      expect(e.message, isNot(contains('App\\Models')));
    }
  });

  test('401 = session perdue, -32003 = refus d\'accès', () {
    expect(() => McpClient.decode(401, null), throwsA(isA<McpException>().having((e) => e.unauthorized, 'unauthorized', true)));
    expect(
      () => McpClient.decode(200, {
        'jsonrpc': '2.0',
        'id': 1,
        'error': {'code': -32003, 'message': 'Permission'},
      }),
      throwsA(isA<McpException>().having((e) => e.status, 'status', 403)),
    );
  });
}
