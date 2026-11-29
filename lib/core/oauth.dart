import 'package:dio/dio.dart';
import 'package:flutter_appauth/flutter_appauth.dart';

import 'config.dart';
import 'mcp_client.dart';
import 'mcp_error.dart';
import 'secure_store.dart';

class OAuthEndpoints {
  const OAuthEndpoints({required this.authorization, required this.token, required this.registration});

  final String authorization;
  final String token;
  final String registration;

  /// Adresses connues de foodeatup.com : servent si la découverte ne répond pas.
  static OAuthEndpoints defaults(String base) =>
      OAuthEndpoints(authorization: '$base/oauth/authorize', token: '$base/api/oauth/token', registration: '$base/api/oauth/register');
}

/// Connexion OAuth 2.0 (code d'autorisation + PKCE) : la page de connexion de FoodEatUp s'ouvre dans
/// le navigateur du téléphone. Jamais de mot de passe dans l'application.
class OAuthService implements TokenProvider {
  OAuthService({required this.store, FlutterAppAuth? appAuth, Dio? dio})
    : _appAuth = appAuth ?? const FlutterAppAuth(),
      _dio = dio ?? Dio(BaseOptions(headers: {'User-Agent': AppConfig.userAgent}));

  final KeyValueStore store;
  final FlutterAppAuth _appAuth;
  final Dio _dio;
  OAuthEndpoints? _endpoints;
  Future<bool>? _refreshing;

  Future<OAuthEndpoints> endpoints() async {
    if (_endpoints != null) return _endpoints!;
    const base = AppConfig.baseUrl;
    try {
      final r = await _dio.get<Map<String, dynamic>>('$base/api/.well-known/oauth-authorization-server');
      final d = r.data ?? const {};
      _endpoints = OAuthEndpoints(
        authorization: (d['authorization_endpoint'] ?? '$base/oauth/authorize') as String,
        token: (d['token_endpoint'] ?? '$base/api/oauth/token') as String,
        registration: (d['registration_endpoint'] ?? '$base/api/oauth/register') as String,
      );
    } catch (_) {
      _endpoints = OAuthEndpoints.defaults(base);
    }
    return _endpoints!;
  }

  /// Enregistrement automatique (RFC 7591) au premier lancement : client public, sans secret.
  Future<String> clientId({bool renew = false}) async {
    if (!renew) {
      final known = await store.read(StoreKeys.clientId);
      if (known != null) return known;
    }
    final e = await endpoints();
    final r = await _dio.post<Map<String, dynamic>>(
      e.registration,
      data: {
        'client_name': AppConfig.appName,
        'redirect_uris': [AppConfig.redirectUri],
        'grant_types': ['authorization_code', 'refresh_token'],
        'response_types': ['code'],
        'token_endpoint_auth_method': 'none',
        'scope': AppConfig.scope,
      },
    );
    final id = r.data?['client_id']?.toString();
    if (id == null || id.isEmpty) throw StateError('Enregistrement refusé par le serveur.');
    await store.write(StoreKeys.clientId, id);
    return id;
  }

  Future<void> signIn() async {
    final e = await endpoints();
    final config = AuthorizationServiceConfiguration(authorizationEndpoint: e.authorization, tokenEndpoint: e.token);
    Future<AuthorizationTokenResponse> essai(String id) => _appAuth.authorizeAndExchangeCode(
      AuthorizationTokenRequest(
        id,
        AppConfig.redirectUri,
        serviceConfiguration: config,
        scopes: const [AppConfig.scope],
        externalUserAgent: ExternalUserAgent.asWebAuthenticationSession,
      ),
    );
    AuthorizationTokenResponse r;
    try {
      r = await essai(await clientId());
    } on FlutterAppAuthPlatformException catch (ex) {
      // Client inconnu du serveur (supprimé) : on se réenregistre une fois.
      if (!(ex.platformErrorDetails.error ?? '').contains('invalid_client')) rethrow;
      r = await essai(await clientId(renew: true));
    }
    await _save(r.accessToken, r.refreshToken, r.accessTokenExpirationDateTime);
  }

  Future<void> _save(String? access, String? refresh, DateTime? expires) async {
    await store.write(StoreKeys.accessToken, access);
    if (refresh != null) await store.write(StoreKeys.refreshToken, refresh);
    await store.write(StoreKeys.expiresAt, expires?.toIso8601String());
  }

  Future<bool> get signedIn async => (await store.read(StoreKeys.accessToken)) != null;

  @override
  Future<String?> accessToken() async {
    final exp = DateTime.tryParse(await store.read(StoreKeys.expiresAt) ?? '');
    if (exp != null && exp.isBefore(DateTime.now().add(const Duration(minutes: 1)))) {
      await refresh();
    }
    return store.read(StoreKeys.accessToken);
  }

  /// Un seul renouvellement à la fois (le serveur révoque le refresh token au premier usage).
  @override
  Future<bool> refresh() => _refreshing ??= _refresh().whenComplete(() => _refreshing = null);

  Future<bool> _refresh() async {
    final rt = await store.read(StoreKeys.refreshToken);
    final id = await store.read(StoreKeys.clientId);
    if (rt == null || id == null) return false;
    try {
      final e = await endpoints();
      final r = await _appAuth.token(
        TokenRequest(
          id,
          AppConfig.redirectUri,
          refreshToken: rt,
          scopes: const [AppConfig.scope],
          serviceConfiguration: AuthorizationServiceConfiguration(authorizationEndpoint: e.authorization, tokenEndpoint: e.token),
        ),
      );
      await _save(r.accessToken, r.refreshToken, r.accessTokenExpirationDateTime);
      return r.accessToken != null;
    } on FlutterAppAuthPlatformException {
      // Jeton refusé par le serveur (révoqué, expiré) : il faut se reconnecter.
      await signOut();
      return false;
    } catch (_) {
      // Panne réseau : on garde la session, l'appel échoue avec « pas de connexion ».
      throw McpException('', status: 0);
    }
  }

  /// Oublie les jetons et le restaurant choisi. L'identifiant OAuth de l'app est gardé.
  Future<void> signOut() async {
    for (final k in [StoreKeys.accessToken, StoreKeys.refreshToken, StoreKeys.expiresAt, StoreKeys.establishmentId, StoreKeys.establishmentName]) {
      await store.write(k, null);
    }
  }
}
