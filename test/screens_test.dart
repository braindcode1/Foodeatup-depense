import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodeatup_depense/app/app.dart';
import 'package:foodeatup_depense/app/router.dart';
import 'package:foodeatup_depense/app/session.dart';
import 'package:foodeatup_depense/core/secure_store.dart';
import 'package:foodeatup_depense/data/expenses_api.dart';
import 'package:foodeatup_depense/data/expenses_api_demo.dart';
import 'package:foodeatup_depense/features/scanner/lot_factures.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

/// Un test par écran, en mode démo : aucune donnée réelle, aucun appel réseau.
void main() {
  setUpAll(() => initializeDateFormatting('fr_FR'));

  Future<ProviderContainer> start(WidgetTester t, {bool demo = true}) async {
    t.view.physicalSize = const Size(1170, 2532);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
    final store = MemoryStore();
    if (demo) await store.write(StoreKeys.demo, '1');
    final container = ProviderContainer(overrides: [storeProvider.overrideWithValue(store)]);
    addTearDown(container.dispose);
    await t.pumpWidget(UncontrolledProviderScope(container: container, child: const DepenseApp()));
    await t.pumpAndSettle();
    return container;
  }

  Future<void> go(WidgetTester t, ProviderContainer c, String path, {Object? extra}) async {
    final r = c.read(routerProvider);
    extra == null ? r.go(path) : r.go(path, extra: extra);
    await t.pumpAndSettle();
  }

  testWidgets('connexion, puis entrée en mode démo', (t) async {
    await start(t, demo: false);
    expect(find.text('Se connecter avec FoodEatUp'), findsOneWidget);
    await t.tap(find.text('Continuer en mode démo'));
    await t.pumpAndSettle();
    expect(find.text('Dépenses du mois (TTC)'), findsOneWidget);
  });

  testWidgets('tableau de bord', (t) async {
    await start(t);
    expect(find.text('Dépenses du mois (TTC)'), findsOneWidget);
    expect(find.text('Déjà payé'), findsOneWidget);
    expect(find.text('Facture moyenne'), findsOneWidget);
    // Écran haut : tout l'accueil est construit sans faire défiler.
    t.view.physicalSize = const Size(1170, 9000);
    await t.pumpAndSettle();
    for (final titre in [
      'Échéances',
      'Sur 6 mois',
      'Achats et ventes',
      'Hausses de prix',
      'TVA déductible',
      'Par fournisseur',
      'Par catégorie',
      'Dernières dépenses',
    ]) {
      expect(find.text(titre), findsOneWidget, reason: titre);
    }
  });

  testWidgets('dépenses et filtre facture manquante', (t) async {
    final c = await start(t);
    await go(t, c, '/expenses');
    expect(find.text('Metro'), findsWidgets);
    await go(t, c, '/expenses?receipt=0');
    expect(find.byType(Scaffold), findsWidgets);
  });

  testWidgets('détail d\'une dépense', (t) async {
    final c = await start(t);
    await go(t, c, '/expenses/1');
    expect(find.textContaining('DEP-2026'), findsWidgets);
  });

  testWidgets('scanner puis vérification', (t) async {
    final c = await start(t);
    await go(t, c, '/scan');
    expect(find.text('Lire la facture'), findsOneWidget);
    final preview = await t.runAsync(
      () => (c.read(apiProvider) as ExpensesApiDemo).scanInvoice(const [
        InvoicePage(bytes: [1], isPdf: false),
      ]),
    );
    await go(t, c, '/review', extra: preview);
    expect(find.text('Vérifier la facture'), findsOneWidget);
    expect(find.text('Courgettes'), findsOneWidget);
  });

  testWidgets('pile de factures : une par une, puis passer', (t) async {
    final c = await start(t);
    await go(t, c, '/scan');
    await t.tap(find.text('Plusieurs factures'));
    await t.pumpAndSettle();
    expect(find.text('Facture suivante'), findsOneWidget);
    final api = c.read(apiProvider) as ExpensesApiDemo;
    final previews = await t.runAsync(
      () async => [
        await api.scanInvoice(const [
          InvoicePage(bytes: [1], isPdf: false),
        ]),
        await api.scanInvoice(const [
          InvoicePage(bytes: [2], isPdf: false),
        ]),
      ],
    );
    c.read(lotFacturesProvider.notifier).commencer(previews!);
    await go(t, c, '/review', extra: previews.first);
    expect(find.text('Facture 1 sur 2'), findsOneWidget);
    expect(find.text('Enregistrer et suivante'), findsOneWidget);
    await t.tap(find.text('Passer'));
    await t.pumpAndSettle();
    expect(find.text('Facture 2 sur 2'), findsOneWidget);
    expect(find.text('Enregistrer la dépense'), findsOneWidget);
  });

  testWidgets('fournisseurs et fiche', (t) async {
    final c = await start(t);
    await go(t, c, '/suppliers');
    expect(find.text('Primeurs du Marché'), findsOneWidget);
    await go(t, c, '/suppliers/2');
    expect(find.text('Produits achetés'), findsOneWidget);
  });

  testWidgets('comptable', (t) async {
    final c = await start(t);
    await go(t, c, '/accountant');
    expect(find.textContaining('dépenses prêtes'), findsOneWidget);
  });

  testWidgets('réglages et sortie de la démo', (t) async {
    final c = await start(t);
    await go(t, c, '/settings');
    await t.tap(find.text('Quitter la démo'));
    await t.pumpAndSettle();
    await t.tap(find.widgetWithText(FilledButton, 'Quitter'));
    await t.pumpAndSettle();
    expect(find.text('Se connecter avec FoodEatUp'), findsOneWidget);
  });
}
