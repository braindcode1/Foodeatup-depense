/// Réglages fixes de l'application. Aucun secret ici : la connexion passe par OAuth.
class AppConfig {
  AppConfig._();

  static const appName = 'FoodEatUp Dépense';
  static const version = '1.0.0';

  /// Adresse du serveur FoodEatUp (modifiable à la compilation pour un serveur de test).
  static const baseUrl = String.fromEnvironment('FOODEATUP_URL', defaultValue: 'https://foodeatup.com');

  static const mcpPath = '/api/mcp';
  static const redirectUri = 'foodeatup-depense://callback';
  static const scope = 'mcp';

  /// Le serveur répond en JSON simple (sans widget) quand le User-Agent commence par « FoodEatUp ».
  /// En ASCII seulement : un accent dans un en-tête HTTP n'est pas garanti.
  static const userAgent = 'FoodEatUp-Depense/$version';

  static const privacyUrl = 'https://foodeatup.com/confidentialite';
  static const deleteAccountUrl = 'https://foodeatup.com/profile';

  /// Limites de la lecture d'une facture (mêmes que le serveur).
  static const maxPages = 6;

  /// Factures d'une même pile (mode « plusieurs factures »).
  static const maxFacturesLot = 10;
  static const maxPdfBytes = 10 * 1024 * 1024;
  static const photoMaxSide = 1600;
}
