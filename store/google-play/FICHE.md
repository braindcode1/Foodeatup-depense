# FoodEatUp Dépense — fiche Google Play

Tout ce qu'il faut pour remplir la Play Console. Langue : français (France).

## Identité

| Champ | Valeur |
|---|---|
| Nom (30 car. max) | FoodEatUp Dépense |
| Paquet | `com.foodeatup.depense` (ne change plus une fois publié) |
| Version du .aab livré | 1.1.0 (numéro de version 2) |
| Catégorie | Professionnel (Business) |
| Type | Application, gratuite |
| Éditeur | FOODEATUP |
| E-mail de contact | contact@foodeatup.com |
| Site | https://foodeatup.com/store/foodeatup-depense |
| Politique de confidentialité | https://foodeatup.com/confidentialite-depense |

## Description courte (78 car. sur 80)

Photographiez vos factures fournisseurs : rangées et prêtes pour le comptable.

## Description complète

Photographiez la facture. FoodEatUp s’occupe du reste.

FoodEatUp Dépense aide le restaurant à tenir ses achats sans paperasse :

• Scanner : une photo par page (6 au plus) ou un PDF. FoodEatUp lit le fournisseur, les lignes, la TVA par taux et le total. Rien n’est enregistré avant votre accord.
• Vérifier : fournisseur reconnu ou nouveau, total lu contre total calculé, doublon bloqué.
• Vos dépenses : du mois, à payer, payées, sans facture. Marquez une facture payée, changez sa catégorie, joignez la facture manquante.
• Vos fournisseurs : SIRET, n° de TVA, produits achetés, dernières factures.
• Pour le comptable : ce qui manque avant l’envoi, catégories rangées automatiquement, puis l’envoi du mois en un geste.
• Rappels : prévenu avant l’échéance d’une facture à payer.
• Mode démo : essayez sans compte, avec un restaurant fictif.

L’application fonctionne avec un compte FoodEatUp (connexion sécurisée, aucun mot de passe gardé dans l’application). Aucune publicité.

## Visuels (ce dossier)

| Fichier | Où le mettre | Format |
|---|---|---|
| `icone-512.png` | Icône de l'application | PNG 512 × 512 |
| `banniere-1024x500.png` | Image de présentation | PNG 1024 × 500 |
| captures ci-dessous | Captures d'écran du téléphone, dans cet ordre | PNG 1080 × 1920 (9:16) |

1. `telephone-01.png`
2. `telephone-02.png`
3. `telephone-03.png`
4. `telephone-04.png`
5. `telephone-05.png`
6. `telephone-06.png`
7. `telephone-07.png`

Vraies captures de l'application, avec des données d'exemple (restaurant et personnes fictifs). Google accepte 8 captures au plus.

## Autorisations réellement demandées (lues dans le .aab 1.1.0 (2))

- `android.permission.INTERNET` — Internet : parler au serveur FoodEatUp (HTTPS).
- `android.permission.CAMERA` — Appareil photo : seulement quand la personne prend une photo.
- `android.permission.POST_NOTIFICATIONS` — Notifications : demandée à la personne (Android 13 et plus), refus possible.
- `android.permission.RECEIVE_BOOT_COMPLETED` — Démarrage : rétablir les notifications après un redémarrage.
- `android.permission.VIBRATE` — Vibration : accompagner une notification.

Les rappels d’échéance sont des notifications locales (programmées sur le téléphone) : pas de Firebase dans cette application.

## Sécurité des données (formulaire Play Console)

- L'application collecte des données : **oui**. Elle en partage avec des tiers : **non** (hébergeur, Firebase et prestataires d'envoi sont des sous-traitants de FoodEatUp, ce n'est pas un partage au sens de Google).
- Toutes les données sont chiffrées en transit : **oui** (HTTPS).
- La personne peut demander la suppression de ses données : **oui**, par e-mail (adresse dans la politique de confidentialité).
- Aucune donnée n'est utilisée pour la publicité, aucune n'est vendue.

| Type de donnée (catégorie Google) | Collectée | Obligatoire ou facultative | Pourquoi |
|---|---|---|---|
| Informations personnelles › Nom, adresse e-mail (compte FoodEatUp) | Oui | Obligatoire | Gestion du compte, connexion |
| Photos et vidéos › Photos (factures photographiées) | Oui, seulement quand la personne photographie une facture | Obligatoire pour le scan | Fonctionnalités de l’appli (lecture de la facture, pièce jointe à la dépense) |
| Fichiers et documents (factures en PDF) | Oui, seulement si la personne choisit un PDF | Facultatif | Fonctionnalités de l’appli |
| Informations financières › Autres informations financières (dépenses, montants, TVA, fournisseurs) | Oui | Obligatoire | Fonctionnalités de l’appli (tenue des achats, envoi au comptable) |

Pas de position, pas de contacts, pas de publicité, pas de traceur publicitaire. Les rappels d’échéance sont programmés sur le téléphone. Le mode démo n’envoie rien. Données chiffrées en transit (HTTPS) ; suppression du compte sur demande (les pièces comptables gardées selon la loi).

## Classification du contenu (questionnaire IARC)

- Catégorie : **Toutes les autres applications** (outil professionnel, ni jeu, ni réseau social).
- Violence, peur, sexualité, langage grossier, drogues, jeux d'argent : **non** à toutes les questions.
- Les utilisateurs peuvent interagir ou échanger du contenu : **non**.
- Partage de la position avec d'autres utilisateurs : **non**.
- Achats numériques : **non**.
- Résultat attendu : Tous publics (PEGI 3).

## Public cible et contenu

- Tranche d'âge : **18 ans et plus** uniquement (outil de travail du restaurant).
- L'application n'attire pas les enfants : **non**.
- Annonces (publicités) : **non, l'application ne contient pas d'annonces**.
- Achats dans l'application : **non**.
- Application d'actualités : non. Application gouvernementale : non. Fonctionnalités financières : aucune. Santé : non.
- Identifiant publicitaire : **non utilisé**.

## Accès à l'application (pour la vérification de Google)

Choisir « Tout ou partie de l'application est réservé » et coller ce texte (en anglais, pour l'équipe de Google) :

```
FoodEatUp Dépense is a professional app for restaurants that use FoodEatUp. No account is needed to review it: on the sign-in screen, tap "Continuer en mode démo". The demo shows a fictional restaurant ("Le Bistrot du Marché") with sample expenses, suppliers and invoices; nothing is sent to our servers in demo mode. Every screen is available in demo mode, including Scanner (camera) and the accountant screen.
```

Rien à créer : le mode démo est sur l’écran de connexion. Dans la Play Console, choisir « Tout ou partie de l’application est réservé » et coller ce texte (Google demande des instructions même si un mode démo existe).

## Suppression du compte

URL à donner dans la Play Console (Contenu de l'application › Suppression des données) :
https://foodeatup.com/confidentialite-depense#droits — l'application ne crée pas de compte : elle se connecte à un compte FoodEatUp existant.
