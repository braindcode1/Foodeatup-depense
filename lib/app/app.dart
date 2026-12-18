import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/config.dart';
import '../intro/gsap_intro.dart';
import 'router.dart';
import 'theme.dart';

class DepenseApp extends ConsumerWidget {
  const DepenseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: AppConfig.appName,
    debugShowCheckedModeBanner: false,
    theme: buildTheme(),
    locale: const Locale('fr', 'FR'),
    supportedLocales: const [Locale('fr', 'FR')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    routerConfig: ref.watch(routerProvider),
    builder: (context, child) => GsapIntro(
      config: const GsapIntroConfig(
        name: 'Dépense',
        tagline: 'Photographiez vos factures, la compta suit toute seule.',
        accent: Color(0xFFFF8A1F),
      ),
      child: child ?? const SizedBox.shrink(),
    ),
  );
}
