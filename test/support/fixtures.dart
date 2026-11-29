import 'dart:convert';
import 'dart:io';

import 'package:foodeatup_depense/core/mcp_client.dart';

/// Réponse JSON-RPC enregistrée sur le vrai serveur (test/fixtures).
Object fixture(String name) => jsonDecode(File('test/fixtures/$name.json').readAsStringSync());

class _NoTokens implements TokenProvider {
  @override
  Future<String?> accessToken() async => 'jeton-de-test';

  @override
  Future<bool> refresh() async => false;
}

/// Client qui rejoue les réponses enregistrées : outil → nom du fichier.
class FixtureClient extends McpClient {
  FixtureClient(this.files) : super(tokens: _NoTokens());

  final Map<String, String> files;
  final calls = <(String, Map<String, dynamic>)>[];

  @override
  Future<Map<String, dynamic>> call(String tool, Map<String, dynamic> arguments) async {
    calls.add((tool, arguments));
    final f = files[tool];
    if (f == null) throw StateError('Pas de réponse enregistrée pour $tool');
    return McpClient.decode(200, fixture(f));
  }
}
