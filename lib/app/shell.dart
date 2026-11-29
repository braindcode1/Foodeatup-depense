import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';
import 'theme.dart';

/// Barre du bas : Accueil, Dépenses, Scanner (au centre), Fournisseurs, Comptable.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const _tabs = ['/', '/expenses', '/scan', '/suppliers', '/accountant'];

  int get _index {
    for (var i = _tabs.length - 1; i > 0; i--) {
      if (location.startsWith(_tabs[i])) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Rappels des échéances : reprogrammés en arrière-plan, sans rien afficher.
    ref.watch(reminderSyncProvider);
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => i == 2 ? context.push('/scan') : context.go(_tabs[i]),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long_rounded), label: 'Dépenses'),
          NavigationDestination(
            icon: CircleAvatar(
              radius: 22,
              backgroundColor: C.accent,
              child: Icon(Icons.document_scanner_rounded, color: C.ink),
            ),
            label: 'Scanner',
            tooltip: 'Scanner une facture',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_shipping_outlined),
            selectedIcon: Icon(Icons.local_shipping_rounded),
            label: 'Fournisseurs',
            tooltip: 'Fournisseurs',
          ),
          NavigationDestination(icon: Icon(Icons.fact_check_outlined), selectedIcon: Icon(Icons.fact_check_rounded), label: 'Comptable'),
        ],
      ),
    );
  }
}
