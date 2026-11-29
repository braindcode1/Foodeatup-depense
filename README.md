# FoodEatUp Dépense

Application Android (et iOS) qui photographie les factures fournisseurs d'un restaurant, les range en dépenses dans FoodEatUp et prépare le mois pour l'expert-comptable.

Elle ne calcule rien elle-même : tout passe par le serveur MCP de FoodEatUp (`https://foodeatup.com/api/mcp`), avec les droits du compte connecté.

## Ce que fait l'application

- **Connexion** par le compte FoodEatUp (OAuth 2.0 avec PKCE). Aucun mot de passe n'est saisi ni gardé dans l'application. Les jetons sont dans le coffre sécurisé du téléphone.
- **Accueil** : dépenses du mois, à payer, factures manquantes, répartition par catégorie.
- **Scanner** : une photo par page (6 au plus) ou un PDF. FoodEatUp lit la facture (`scan_expense_invoice`). Rien n'est enregistré avant votre accord.
- **Vérifier** : fournisseur reconnu ou nouveau, lignes, TVA par taux, total lu contre total calculé, doublon bloqué. Puis `save_scanned_expense` : un aperçu, puis la confirmation.
- **Dépenses** : liste page par page, recherche, filtres. Fiche d'une dépense : marquer payée, changer la catégorie, joindre ou remplacer la facture.
- **Fournisseurs** : SIRET, n° de TVA, produits achetés, dernières factures.
- **Comptable** : ce qui manque avant l'envoi, rangement automatique des catégories, envoi du mois.
- **Mode démo** : un restaurant fictif, en mémoire, sans réseau.

Toute écriture suit la règle du serveur : aperçu d'abord, puis `confirm: true` après accord.

## Développer

```bash
flutter pub get
dart run build_runner build
flutter analyze --fatal-infos
flutter test
flutter run --dart-define=FOODEATUP_URL=https://foodeatup.com
```

Les tests lisent de vraies réponses du serveur enregistrées dans `test/fixtures`.

## Construire

La CI (`.github/workflows/build-apk.yml`) analyse, teste, puis construit :

- l'APK de test `foodeatup-depense.apk` et son empreinte SHA-256, publiés dans la pré-version `app-latest` ;
- le bundle signé `foodeatup-depense.aab` pour Google Play, seulement si la clé de signature est dans les secrets du dépôt.

Secrets attendus : `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`.
`android/key.properties` est écrit par la CI puis effacé ; il n'est jamais commité.

Identifiant : `com.foodeatup.depense`. Retour de connexion : `foodeatup-depense://callback`.
