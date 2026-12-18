import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodeatup_depense/app/app.dart';
import 'package:foodeatup_depense/app/router.dart';
import 'package:foodeatup_depense/app/session.dart';
import 'package:foodeatup_depense/core/secure_store.dart';
import 'package:intl/date_symbol_data_local.dart';

/// Captures Google Play (téléphone 1080 x 1920, 9:16) en mode démo : données fictives.
/// flutter test tool/play_store_test.dart --update-goldens  → tool/captures-play/*.png (puis python3 tool/play_store.py)
void main() {
  setUpAll(() async {
    await initializeDateFormatting('fr_FR');
    final loader = FontLoader('Poppins');
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      loader.addFont(Future.value(ByteData.sublistView(File('assets/fonts/Poppins-$w.ttf').readAsBytesSync())));
    }
    await loader.load();
    final icons = FontLoader('MaterialIcons');
    final f = File('${Platform.environment['FLUTTER_ROOT'] ?? '/opt/sdk/flutter'}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
    if (f.existsSync()) {
      icons.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
      await icons.load();
    }
  });

  const ecrans = [
    ('01-accueil', '/'),
    ('02-depenses', '/expenses'),
    ('03-fournisseurs', '/suppliers'),
    ('04-comptable', '/accountant'),
    ('05-scanner', '/scan'),
    ('06-reglages', '/settings'),
  ];
  for (final (nom, chemin) in ecrans) {
    testWidgets(nom, (t) async {
      t.view.physicalSize = const Size(1080, 1920);
      t.view.devicePixelRatio = 3;
      addTearDown(t.view.reset);
      final store = MemoryStore();
      await store.write(StoreKeys.demo, '1');
      final c = ProviderContainer(overrides: [storeProvider.overrideWithValue(store)]);
      addTearDown(c.dispose);
      await t.pumpWidget(UncontrolledProviderScope(container: c, child: const DepenseApp()));
      await t.pumpAndSettle();
      c.read(routerProvider).go(chemin);
      await t.pumpAndSettle();
      await expectLater(find.byType(DepenseApp), matchesGoldenFile('captures-play/$nom.png'));
    });
  }

  testWidgets('00-connexion', (t) async {
    t.view.physicalSize = const Size(1080, 1920);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
    final c = ProviderContainer(overrides: [storeProvider.overrideWithValue(MemoryStore())]);
    addTearDown(c.dispose);
    await t.pumpWidget(UncontrolledProviderScope(container: c, child: const DepenseApp()));
    await t.pumpAndSettle();
    await expectLater(find.byType(DepenseApp), matchesGoldenFile('captures-play/00-connexion.png'));
  });
}
