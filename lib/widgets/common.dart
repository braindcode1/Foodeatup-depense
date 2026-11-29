import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/theme.dart';
import '../core/mcp_error.dart';
import '../data/models.dart';

/// Carte blanche arrondie des écrans.
class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.onTap});

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(padding: padding, child: child),
    ),
  );
}

class Pill extends StatelessWidget {
  const Pill(this.text, {super.key, this.color = C.primary, this.background = C.primarySoft, this.icon});

  final String text;
  final Color color;
  final Color background;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(99)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[Icon(icon, size: 14, color: color), const SizedBox(width: 4)],
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: color),
          ),
        ),
      ],
    ),
  );
}

class StatusPill extends StatelessWidget {
  const StatusPill(this.status, {super.key});

  final ExpenseStatus status;

  @override
  Widget build(BuildContext context) => switch (status) {
    ExpenseStatus.payee => Pill(status.label, color: C.success, background: C.successSoft),
    ExpenseStatus.enAttente => Pill(status.label, color: C.warning, background: C.warningSoft),
    ExpenseStatus.decline => Pill(status.label, color: C.danger, background: C.dangerSoft),
  };
}

/// Bandeau d'alerte (avertissement, doublon, erreur).
class Banner2 extends StatelessWidget {
  const Banner2(this.text, {super.key, this.danger = false, this.icon});

  final String text;
  final bool danger;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: danger ? C.dangerSoft : C.warningSoft, borderRadius: BorderRadius.circular(16)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon ?? (danger ? Icons.block : Icons.warning_amber_rounded), color: danger ? C.danger : C.warning, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 13, color: danger ? C.danger : C.warning)),
          ),
        ],
      ),
    ),
  );
}

class Avatar extends StatelessWidget {
  const Avatar(this.name, {super.key, this.size = 40});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final letters = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).take(2).map((w) => w[0].toUpperCase()).join();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: C.primarySoft, shape: BoxShape.circle),
      child: Text(
        letters.isEmpty ? '?' : letters,
        style: const TextStyle(color: C.primary, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// Liste vide : ce qu'il faut faire, jamais un écran blanc.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.text, this.action});

  final IconData icon;
  final String title;
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
    child: Column(
      children: [
        Icon(icon, size: 48, color: C.muted),
        const SizedBox(height: 12),
        Text(title, style: Theme.of(context).textTheme.titleMedium, textAlign: TextAlign.center),
        const SizedBox(height: 6),
        Text(text, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
        if (action != null) ...[const SizedBox(height: 16), action!],
      ],
    ),
  );
}

/// Erreur d'un écran avec « Réessayer ».
class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: Icons.cloud_off_rounded,
    title: 'Impossible de charger',
    text: messageOf(error),
    action: OutlinedButton(onPressed: onRetry, child: const Text('Réessayer')),
  );
}

String messageOf(Object e) => e is McpException ? e.message : 'Une erreur est survenue. Réessayez.';

/// Écran qui affiche une valeur asynchrone : chargement, erreur, ou contenu.
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({super.key, required this.value, required this.builder, required this.onRetry});

  final AsyncValue<T> value;
  final Widget Function(T) builder;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => value.when(
    data: builder,
    loading: () => const Center(
      child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator()),
    ),
    error: (e, _) => ErrorState(error: e, onRetry: onRetry),
  );
}

void toast(BuildContext context, String text, {bool error = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text), backgroundColor: error ? C.danger : C.ink));
}

/// Feuille de confirmation d'une écriture : le serveur a rendu l'aperçu, la personne accepte.
Future<bool> confirmSheet(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  List<Widget> details = const [],
  bool danger = false,
}) async {
  final ok = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: Colors.white,
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(message, style: const TextStyle(color: C.muted)),
            ...details,
            const SizedBox(height: 20),
            FilledButton(
              style: danger ? FilledButton.styleFrom(backgroundColor: C.danger) : null,
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(confirmLabel),
            ),
            const SizedBox(height: 8),
            OutlinedButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Annuler')),
          ],
        ),
      ),
    ),
  );
  return ok == true;
}

/// Ligne « libellé ……… valeur ».
class KeyValue extends StatelessWidget {
  const KeyValue(this.label, this.value, {super.key, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: bold ? C.ink : C.muted, fontWeight: bold ? FontWeight.w600 : null),
          ),
        ),
        Text(
          value,
          style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w500, fontSize: bold ? 17 : 14),
        ),
      ],
    ),
  );
}

/// Badge du mode démo, visible en haut de chaque écran.
class DemoBadge extends ConsumerWidget {
  const DemoBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      const Pill('Démo · données fictives', color: C.warning, background: C.warningSoft, icon: Icons.science_outlined);
}
