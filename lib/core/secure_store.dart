import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Coffre du téléphone : jetons de connexion, identifiant OAuth de l'app et restaurant choisi.
/// Aucune donnée métier (dépenses, fournisseurs) n'est gardée sur l'appareil.
abstract class KeyValueStore {
  Future<String?> read(String key);
  Future<void> write(String key, String? value);
  Future<void> deleteAll();
}

class SecureStore implements KeyValueStore {
  SecureStore([FlutterSecureStorage? storage]) : _s = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _s;

  @override
  Future<String?> read(String key) => _s.read(key: key);

  @override
  Future<void> write(String key, String? value) => value == null ? _s.delete(key: key) : _s.write(key: key, value: value);

  @override
  Future<void> deleteAll() => _s.deleteAll();
}

/// Coffre en mémoire, pour les tests.
class MemoryStore implements KeyValueStore {
  final Map<String, String> data = {};

  @override
  Future<String?> read(String key) async => data[key];

  @override
  Future<void> write(String key, String? value) async => value == null ? data.remove(key) : data[key] = value;

  @override
  Future<void> deleteAll() async => data.clear();
}

class StoreKeys {
  StoreKeys._();
  static const accessToken = 'access_token';
  static const refreshToken = 'refresh_token';
  static const expiresAt = 'expires_at';
  static const clientId = 'oauth_client_id';
  static const establishmentId = 'establishment_id';
  static const establishmentName = 'establishment_name';
  static const demo = 'demo_mode';
  static const remindersOff = 'reminders_off';
}
