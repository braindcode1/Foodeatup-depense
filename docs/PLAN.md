# FoodEatUp Dépense — plan (à valider avant d'écrire le code)

Application Flutter (Android d'abord) qui permet au restaurateur de photographier ses factures, de les ranger en dépenses, de suivre ses fournisseurs et de préparer le mois pour son expert-comptable. Elle ne garde aucune donnée métier : tout passe par le serveur MCP FoodEatUp. Seuls les jetons de connexion restent sur le téléphone, dans le coffre sécurisé.

Références lues : spécification et écrans du prototype Lovable `braindcode1/plate-to-ledger` (8 écrans, mêmes noms d'outils) ; maquettes Figma `cA2ALO1wSKGjnbPNhx0ysx` (lues écran par écran au moment de coder chacun).

## 1. Identité

- applicationId `com.foodeatup.depense`, nom « FoodEatUp Dépense ».
- User-Agent `FoodEatUp Dépense/<version>` : le serveur répond en JSON, sans widget.
- Charte : bleu FoodEatUp, police Poppins embarquée, formats français (1 248,62 €, JJ/MM/AAAA).

## 2. Connexion (OAuth 2.0, rien à saisir à part son compte)

1. Découverte : `GET /api/.well-known/oauth-protected-resource` puis `/api/.well-known/oauth-authorization-server` (repli intégré sur les adresses connues).
2. Enregistrement automatique au premier lancement : `POST /api/oauth/register`, client public, retour `foodeatup-depense://callback` ; identifiant gardé sur l'appareil, réenregistrement si refusé.
3. `flutter_appauth` : Authorization Code + PKCE S256, scope `mcp`, page de connexion de FoodEatUp dans le navigateur du téléphone. Jamais de mot de passe dans l'app.
4. Jetons dans `flutter_secure_storage` ; 401 → renouvellement → sinon retour à l'écran de connexion.
5. Restaurant : `list_my_establishments`. Un seul → choisi tout seul. Plusieurs → liste une fois, choix gardé, modifiable dans Réglages.
6. Mode démo séparé (« Continuer en mode démo ») : `ExpensesApiDemo`, données fictives de novembre 2026, jamais mélangées aux vraies.

## 3. Écrans et outils MCP

| # | Écran | Outils |
|---|-------|--------|
| 01 | Connexion | OAuth, `list_my_establishments` |
| 02 | Tableau de bord | `finance_summary`, `list_expenses`, `list_expense_receipts` (pièces manquantes) |
| 03 | Scanner | caméra ou fichier, 6 pages max, PDF ≤ 10 Mo, images ramenées à 1600 px JPEG → `scan_expense_invoice` (aperçu + `scan_id` 2 h, rien n'est enregistré) |
| 04 | Vérifier | aperçu (fournisseur, n°, dates, lignes et catégories, totaux lus / calculés, avertissements, doublon) → `save_scanned_expense` aperçu puis `confirm: true`. La photo n'est jamais renvoyée |
| 05 | Dépenses | `list_expenses` (statut, recherche), pièce manquante signalée |
| 06 | Détail | `get_expense`, `get_expense_receipt_link`, `attach_expense_receipt` |
| 07 | Fournisseurs | `list_suppliers`, `get_supplier`, `list_supplier_products`, `create_supplier` |
| 08 | Pour le comptable | `check_expenses_for_accountant` (mois), `categorize_expenses` (aperçu puis confirmation), `list_expense_categories` |
| — | Réglages | restaurant actif, déconnexion, mode démo, politique de confidentialité, suppression du compte |

## 4. Ce qui manque côté serveur (prompt n°1, dépôt stockvisionai)

Ces gestes n'ont pas encore d'outil MCP. Dans l'app ils seront affichés « Bientôt disponible », désactivés, jamais simulés en mode réel :

- `update_expense` (marquer payée, moyen et date de paiement, corriger) + colonne `expenses.paid_at` ;
- `delete_expense` ;
- `update_supplier` (SIRET, TVA, coordonnées) ; `create_supplier` avec SIRET et TVA ;
- `expense_stats` (par catégorie, fournisseur, mois) ;
- `send_expenses_to_accountant` (envoyer le paquet du mois) ;
- filtres et pagination de `list_expenses`.

Je propose de les faire en premier dans une PR en brouillon sur stockvisionai (comme le prompt n°1), pour que l'app soit complète dès la première version.

## 5. Architecture

```
lib/
  app/            routes (go_router), thème, textes
  core/           client MCP (Dio, JSON-RPC 2.0, User-Agent, 401 → refresh), OAuth, stockage sécurisé, formats
  data/           ExpensesApi (interface), ExpensesApiMcp (vrai), ExpensesApiDemo (fictif), modèles freezed
  features/       auth, dashboard, scanner, review, expenses, suppliers, accountant, settings
test/             un test de widget par écran + tests du client MCP (réponses simulées)
```

- Riverpod pour l'état, go_router, Dio, freezed + json_serializable, flutter_secure_storage, flutter_appauth, image_picker / camera, file_picker.
- Écritures : toujours aperçu → accord → `confirm: true`. Erreurs du serveur (402, 403, 422, 429) dites en français à l'écran.

## 6. Livraison

1. `flutter analyze --fatal-infos` et tests verts.
2. GitHub Action : APK de test (release `app-latest`, nom stable `foodeatup-depense.apk`, empreinte SHA-256) ; `.aab` signé quand les secrets de signature sont posés (`android/key.properties` créé dans la CI, jamais commité).
3. Captures réelles (mode démo) pour la fiche du Store FoodEatUp.
4. Arrêt avant Google Play : l'APK de test et le `.aab` sont prêts, la publication reste à faire par vous.

## 7. Ce que je ne peux pas faire d'ici

- Flutter n'est pas installé dans cette session : je l'installe (SDK depuis storage.googleapis.com) ; si le réseau le refuse, je vous le dirai et la CI GitHub construira l'APK.
- Pas de téléphone branché : essais réels de la caméra et de la connexion sur votre appareil.

## À valider

1. Ce plan (écrans, pile, mode démo).
2. Faire d'abord les outils serveur manquants (§ 4) dans une PR en brouillon sur stockvisionai ?
