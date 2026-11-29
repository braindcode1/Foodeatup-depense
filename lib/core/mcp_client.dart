import 'dart:convert';

import 'package:dio/dio.dart';

import 'config.dart';
import 'mcp_error.dart';

/// Fournit le jeton d'accès et sait le renouveler une fois (401).
abstract class TokenProvider {
  Future<String?> accessToken();

  /// Renouvelle le jeton. Rend faux si la session est perdue (il faut se reconnecter).
  Future<bool> refresh();
}

/// Client du serveur MCP FoodEatUp : JSON-RPC 2.0, `tools/call`, réponse JSON dans content[0].text.
class McpClient {
  McpClient({required this.tokens, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: AppConfig.baseUrl,
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 90), // la lecture d'une facture peut être longue
              headers: {'User-Agent': AppConfig.userAgent, 'Accept': 'application/json'},
            ),
          );

  final TokenProvider tokens;
  final Dio _dio;
  int _id = 0;

  Future<Map<String, dynamic>> call(String tool, Map<String, dynamic> arguments) async {
    try {
      return await _appel(tool, arguments);
    } on McpException catch (e) {
      if (!e.unauthorized) rethrow;
      if (!await tokens.refresh()) rethrow;
      return _appel(tool, arguments);
    }
  }

  Future<Map<String, dynamic>> _appel(String tool, Map<String, dynamic> arguments) async {
    final token = await tokens.accessToken();
    if (token == null) throw McpException('', status: 401);
    final Response<dynamic> r;
    try {
      r = await _dio.post<dynamic>(
        AppConfig.mcpPath,
        data: {
          'jsonrpc': '2.0',
          'id': ++_id,
          'method': 'tools/call',
          'params': {'name': tool, 'arguments': arguments},
        },
        options: Options(headers: {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'}, validateStatus: (_) => true),
      );
    } on DioException catch (e) {
      throw McpException(e.message ?? '', status: 0);
    }
    return decode(r.statusCode ?? 0, r.data);
  }

  /// Lit une réponse du serveur (séparé pour les tests).
  static Map<String, dynamic> decode(int httpStatus, Object? body) {
    if (httpStatus == 401) throw McpException('', status: 401);
    if (httpStatus == 429) throw McpException('', status: 429);
    final data = body is String ? _json(body) : body;
    if (data is! Map) {
      throw McpException('', status: httpStatus >= 400 ? httpStatus : 500);
    }
    final error = data['error'];
    if (error is Map) {
      final status = (error['data'] is Map ? error['data']['status'] : null);
      final code = error['code'] is int ? error['code'] as int : null;
      // -32003 = refus d'accès (droits ou restaurant d'un autre compte).
      final s = status is int ? status : (code == -32003 ? 403 : (code == -32601 ? 404 : 422));
      throw McpException(error['message']?.toString() ?? '', status: s, code: code);
    }
    final result = data['result'];
    if (result is! Map) throw McpException('', status: 500);
    final content = result['content'];
    final text = content is List && content.isNotEmpty && content.first is Map ? content.first['text'] : null;
    final parsed = text is String ? _json(text) : (result['structuredContent'] ?? result);
    if (result['isError'] == true) {
      throw McpException(parsed is Map ? (parsed['message'] ?? parsed['error'] ?? '').toString() : (text ?? '').toString(), status: 422);
    }
    if (parsed is Map) return Map<String, dynamic>.from(parsed);
    if (parsed is List) return {'data': parsed};
    return {'value': parsed};
  }

  static Object? _json(String s) {
    try {
      return jsonDecode(s);
    } catch (_) {
      return s;
    }
  }
}
