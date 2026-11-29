import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../core/config.dart';
import '../../core/secure_store.dart';
import '../../data/providers.dart';
import '../../widgets/common.dart';

/// Réglages : restaurant, déconnexion, confidentialité, suppression du compte.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(sessionProvider).value;
    final demo = s?.demo ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
        children: [
          Panel(
            child: Row(
              children: [
                Avatar(s?.establishment?.name ?? '?'),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s?.establishment?.name ?? '—', style: const TextStyle(fontWeight: FontWeight.w600)),
                      Text(demo ? 'Mode démo · rien n\'est envoyé' : 'Restaurant ouvert', style: const TextStyle(fontSize: 12, color: C.muted)),
                    ],
                  ),
                ),
                if (demo) const Flexible(child: DemoBadge()),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Panel(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Column(
              children: [
                if (!demo) const _RappelsEcheances(),
                if (!demo)
                  ListTile(
                    leading: const Icon(Icons.storefront_outlined),
                    title: const Text('Changer de restaurant'),
                    onTap: () => ref.read(sessionProvider.notifier).changeEstablishment(),
                  ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Confidentialité'),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => launchUrl(Uri.parse(AppConfig.privacyUrl), mode: LaunchMode.externalApplication),
                ),
                if (!demo)
                  ListTile(
                    leading: const Icon(Icons.delete_outline_rounded),
                    title: const Text('Supprimer mon compte'),
                    subtitle: const Text('Votre compte FoodEatUp se supprime depuis Mon profil sur foodeatup.com.'),
                    trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                    onTap: () => launchUrl(Uri.parse(AppConfig.deleteAccountUrl), mode: LaunchMode.externalApplication),
                  ),
                ListTile(
                  leading: const Icon(Icons.logout_rounded, color: C.danger),
                  title: Text(demo ? 'Quitter la démo' : 'Se déconnecter', style: const TextStyle(color: C.danger)),
                  onTap: () async {
                    final ok = await confirmSheet(
                      context,
                      title: demo ? 'Quitter la démo ?' : 'Se déconnecter ?',
                      message: demo ? 'Les données fictives sont effacées.' : 'Vos données restent dans FoodEatUp.',
                      confirmLabel: demo ? 'Quitter' : 'Se déconnecter',
                      danger: true,
                    );
                    if (ok) await ref.read(sessionProvider.notifier).signOut();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text('${AppConfig.appName} · version ${AppConfig.version}', style: TextStyle(fontSize: 12, color: C.muted)),
          ),
        ],
      ),
    );
  }
}

/// Rappel la veille d'une échéance, à 9 h. Notification de l'appareil : aucun service extérieur.
class _RappelsEcheances extends ConsumerStatefulWidget {
  const _RappelsEcheances();

  @override
  ConsumerState<_RappelsEcheances> createState() => _RappelsEcheancesState();
}

class _RappelsEcheancesState extends ConsumerState<_RappelsEcheances> {
  bool? _on;

  @override
  void initState() {
    super.initState();
    ref.read(storeProvider).read(StoreKeys.remindersOff).then((v) {
      if (mounted) setState(() => _on = v != '1');
    });
  }

  Future<void> _set(bool v) async {
    setState(() => _on = v);
    if (v) await ref.read(reminderProvider).askPermission();
    await ref.read(storeProvider).write(StoreKeys.remindersOff, v ? '0' : '1');
    ref.invalidate(reminderSyncProvider);
  }

  @override
  Widget build(BuildContext context) => SwitchListTile(
    secondary: const Icon(Icons.notifications_active_outlined),
    title: const Text('Rappel la veille des échéances'),
    subtitle: const Text('Une notification à 9 h, la veille de chaque facture à payer.'),
    value: _on ?? true,
    onChanged: _on == null ? null : _set,
  );
}
