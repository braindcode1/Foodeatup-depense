import 'package:material_ui/material_ui.dart';

import '../app/theme.dart';
import '../data/models.dart';

/// Choix d'une catégorie, rangées comme l'expert-comptable les attend, avec leur compte.
Future<String?> pickCategory(BuildContext context, List<CategoryGroup> groups, {String? current}) => showModalBottomSheet<String>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: Colors.white,
  builder: (ctx) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.75,
    maxChildSize: 0.95,
    builder: (ctx, scroll) => ListView(
      controller: scroll,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        Text('Catégorie', style: Theme.of(ctx).textTheme.titleLarge),
        const SizedBox(height: 4),
        const Text('Le compte proposé est celui des restaurants : à valider avec votre expert-comptable.', style: TextStyle(fontSize: 12, color: C.muted)),
        for (final g in groups) ...[
          Padding(
            padding: const EdgeInsets.only(top: 18, bottom: 6),
            child: Text(
              g.label.toUpperCase(),
              style: const TextStyle(fontSize: 11, letterSpacing: .8, color: C.muted, fontWeight: FontWeight.w600),
            ),
          ),
          for (final c in g.categories)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(c.label),
              subtitle: c.examples == null ? null : Text(c.examples!, style: const TextStyle(fontSize: 12)),
              trailing: c.key == current
                  ? const Icon(Icons.check_circle_rounded, color: C.primary)
                  : Text(c.account, style: const TextStyle(fontSize: 12, color: C.muted)),
              onTap: () => Navigator.pop(ctx, c.key),
            ),
        ],
      ],
    ),
  ),
);
