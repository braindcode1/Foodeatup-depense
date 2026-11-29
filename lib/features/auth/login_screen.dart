import 'package:dio/dio.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../core/mcp_error.dart';
import '../../widgets/common.dart';

/// 01 — Connexion : la page de FoodEatUp s'ouvre dans le navigateur du téléphone (OAuth).
class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    final loading = session.isLoading;
    final error = session.hasError ? session.error : null;
    final annule = error is FlutterAppAuthUserCancelledException;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          children: [
            Image.asset('assets/images/logo.png', height: 26, alignment: Alignment.centerLeft, semanticLabel: 'FoodEatUp'),
            const SizedBox(height: 40),
            Center(child: Image.asset('assets/images/chef.png', height: 150, excludeFromSemantics: true)),
            const SizedBox(height: 28),
            Text('Vos factures, rangées pour votre comptable', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            const Text(
              'Photographiez une facture : FoodEatUp la lit, la range dans la bonne catégorie et la garde pour votre expert-comptable.',
              style: TextStyle(color: C.muted),
            ),
            const SizedBox(height: 28),
            if (error != null && !annule) ...[Banner2(_message(error), danger: true), const SizedBox(height: 16)],
            FilledButton.icon(
              onPressed: loading ? null : () => ref.read(sessionProvider.notifier).signIn(),
              icon: loading
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.login_rounded),
              label: Text(loading ? 'Connexion…' : 'Se connecter avec FoodEatUp'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: loading ? null : () => ref.read(sessionProvider.notifier).startDemo(), child: const Text('Continuer en mode démo')),
            const SizedBox(height: 20),
            const Text(
              'La connexion se fait sur la page de FoodEatUp : l\'application ne voit jamais votre mot de passe. '
              'Le mode démo montre des données fictives, rien n\'est envoyé.',
              style: TextStyle(fontSize: 12, color: C.muted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Dit à quelle étape la connexion a bloqué, sans détail technique inutile.
String _message(Object e) {
  if (e is McpException) return e.message;
  if (e is FlutterAppAuthPlatformException) {
    final d = e.platformErrorDetails;
    final code = [d.error, d.errorDescription].whereType<String>().where((x) => x.isNotEmpty).join(' · ');
    return 'La page de connexion FoodEatUp n\'a pas renvoyé vers l\'application. Réessayez.${code.isEmpty ? '' : ' ($code)'}';
  }
  if (e is DioException) return 'Le serveur FoodEatUp ne répond pas. Vérifiez la connexion internet et réessayez.';
  return 'La connexion a échoué. Réessayez.';
}
