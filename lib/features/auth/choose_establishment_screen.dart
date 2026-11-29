import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../widgets/common.dart';

/// Choix du restaurant quand le compte en a plusieurs (une fois, gardé ; modifiable dans Réglages).
class ChooseEstablishmentScreen extends ConsumerWidget {
  const ChooseEstablishmentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final choices = ref.watch(sessionProvider).value?.choices ?? const [];
    return Scaffold(
      appBar: AppBar(title: const Text('Quel restaurant ?')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Votre compte a plusieurs restaurants. Choisissez celui dont vous gérez les dépenses.', style: TextStyle(color: C.muted)),
          const SizedBox(height: 16),
          for (final e in choices) ...[
            Panel(
              onTap: () => ref.read(sessionProvider.notifier).choose(e),
              child: Row(
                children: [
                  Avatar(e.name),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                        if (e.city != null) Text(e.city!, style: const TextStyle(fontSize: 12, color: C.muted)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: C.muted),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 12),
          TextButton(onPressed: () => ref.read(sessionProvider.notifier).signOut(), child: const Text('Se déconnecter')),
        ],
      ),
    );
  }
}
