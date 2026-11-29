import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodeatup_depense/app/app.dart';
import 'package:foodeatup_depense/app/router.dart';
import 'package:foodeatup_depense/app/session.dart';
import 'package:foodeatup_depense/core/secure_store.dart';
import 'package:intl/date_symbol_data_local.dart';

/// Captures des écrans en mode démo (données fictives), avec la vraie police.
/// flutter test tool/captures_test.dart --update-goldens  → captures/*.png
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

  for (final (nom, chemin, hauteur) in const [('01-accueil', '/', 4400.0), ('02-depenses', '/expenses', 2532.0)]) {
    testWidgets(nom, (t) async {
      t.view.physicalSize = Size(1170, hauteur);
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
      await expectLater(find.byType(DepenseApp), matchesGoldenFile('../captures/$nom.png'));
    });
  }
}
