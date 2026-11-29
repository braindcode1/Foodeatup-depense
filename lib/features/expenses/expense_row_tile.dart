import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';
import '../../core/format.dart';
import '../../data/models.dart';
import '../../widgets/common.dart';

/// Une dépense dans une liste.
class ExpenseRowTile extends StatelessWidget {
  const ExpenseRowTile({super.key, required this.expense, required this.onTap});

  final ExpenseRow expense;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final e = expense;
    return Panel(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Avatar(e.supplierName ?? '?'),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  e.supplierName ?? 'Fournisseur inconnu',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${Fmt.date(e.purchaseDate)} · ${e.invoiceReference ?? e.number}',
                  style: const TextStyle(fontSize: 12, color: C.muted),
                  overflow: TextOverflow.ellipsis,
                ),
                if (!e.hasReceipt) ...[
                  const SizedBox(height: 6),
                  const Pill('Facture manquante', color: C.danger, background: C.dangerSoft, icon: Icons.attach_file_rounded),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(Fmt.euro(e.total), style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              StatusPill(e.status),
            ],
          ),
        ],
      ),
    );
  }
}
