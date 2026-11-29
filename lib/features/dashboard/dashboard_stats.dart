import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';
import '../../core/format.dart';
import '../../data/models.dart';
import '../../data/providers.dart';
import '../../widgets/common.dart';

Widget _espace(Widget w) => Padding(padding: const EdgeInsets.only(top: 12), child: w);

/// Échéances : factures en retard et à payer dans les 7 jours (lues sur les dépenses « à payer »).
class DueSoonPanel extends ConsumerWidget {
  const DueSoonPanel({super.key, this.today});

  final DateTime? today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unpaid = ref.watch(unpaidProvider).value;
    if (unpaid == null || unpaid.isEmpty) return const SizedBox.shrink();
    final now = today ?? DateTime.now();
    final day = DateTime(now.year, now.month, now.day);
    final late = <ExpenseRow>[];
    final soon = <ExpenseRow>[];
    for (final e in unpaid) {
      final d = Fmt.parseDate(e.dueDate);
      if (d == null) continue;
      if (d.isBefore(day)) {
        late.add(e);
      } else if (!d.isAfter(day.add(const Duration(days: 7)))) {
        soon.add(e);
      }
    }
    if (late.isEmpty && soon.isEmpty) return const SizedBox.shrink();
    double sum(List<ExpenseRow> l) => l.fold(0, (s, e) => s + e.total);
    final next = [...late, ...soon]..sort((a, b) => (a.dueDate ?? '').compareTo(b.dueDate ?? ''));
    return _espace(
      Panel(
        onTap: () => context.go('/expenses?status=en_attente'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Échéances', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Row(
              children: [
                if (late.isNotEmpty)
                  Expanded(
                    child: _Chiffre(
                      label: 'En retard',
                      value: Fmt.euro(sum(late)),
                      detail: '${late.length} facture${late.length > 1 ? 's' : ''}',
                      color: C.danger,
                    ),
                  ),
                if (late.isNotEmpty && soon.isNotEmpty) const SizedBox(width: 12),
                if (soon.isNotEmpty)
                  Expanded(
                    child: _Chiffre(
                      label: 'Sous 7 jours',
                      value: Fmt.euro(sum(soon)),
                      detail: '${soon.length} facture${soon.length > 1 ? 's' : ''}',
                      color: C.warning,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            for (final e in next.take(3))
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(e.supplierName ?? e.number, style: const TextStyle(fontSize: 13), overflow: TextOverflow.ellipsis),
                    ),
                    Text('${Fmt.date(e.dueDate)} · ', style: const TextStyle(fontSize: 12, color: C.muted)),
                    Text(Fmt.euro(e.total), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Chiffre extends StatelessWidget {
  const _Chiffre({required this.label, required this.value, required this.detail, required this.color});

  final String label;
  final String value;
  final String detail;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: color.withValues(alpha: .08), borderRadius: BorderRadius.circular(14)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        ),
        Text(detail, style: const TextStyle(fontSize: 11, color: C.muted)),
      ],
    ),
  );
}

/// Dépenses des 6 derniers mois, en barres. Le mois affiché est en couleur.
class TrendPanel extends ConsumerWidget {
  const TrendPanel({super.key, required this.month});

  final String month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trend = ref.watch(trendProvider(month)).value;
    if (trend == null) return const SizedBox.shrink();
    final max = trend.map((g) => g.ttc).fold<double>(0, (a, b) => a > b ? a : b);
    if (max == 0) return const SizedBox.shrink();
    final withData = trend.where((g) => g.ttc > 0).toList();
    final average = withData.isEmpty ? 0.0 : withData.fold<double>(0, (s, g) => s + g.ttc) / withData.length;
    return _espace(
      Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text('Sur 6 mois', style: Theme.of(context).textTheme.titleMedium)),
                Text('Moyenne ${Fmt.euroRond(average)} / mois', style: const TextStyle(fontSize: 12, color: C.muted)),
              ],
            ),
            const SizedBox(height: 14),
            Semantics(
              label: 'Dépenses par mois : ${trend.map((g) => '${Fmt.mois(g.key)} ${Fmt.euroRond(g.ttc)}').join(', ')}',
              child: ExcludeSemantics(
                child: SizedBox(
                  height: 140,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (final g in trend)
                        Expanded(
                          child: GestureDetector(
                            onTap: () => ref.read(monthProvider.notifier).set(g.key),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  FittedBox(
                                    child: Text(
                                      g.ttc == 0 ? '—' : Fmt.euroRond(g.ttc).replaceAll(' €', ''),
                                      style: TextStyle(fontSize: 10, color: g.key == month ? C.ink : C.muted, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    height: 4 + 92 * (g.ttc / max),
                                    decoration: BoxDecoration(color: g.key == month ? C.primary : C.primarySoft, borderRadius: BorderRadius.circular(6)),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _court(g.key),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: g.key == month ? C.primary : C.muted,
                                      fontWeight: g.key == month ? FontWeight.w700 : FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const _mois = ['janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin', 'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.'];

  static String _court(String ym) {
    final m = int.tryParse(ym.length >= 7 ? ym.substring(5, 7) : '') ?? 0;
    return m >= 1 && m <= 12 ? _mois[m - 1] : ym;
  }
}

/// Les fournisseurs qui pèsent le plus dans le mois, avec leur part. Un toucher ouvre la fiche.
class TopSuppliersPanel extends ConsumerWidget {
  const TopSuppliersPanel({super.key, required this.month});

  final String month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(statsByProvider((month, 'supplier'))).value;
    if (s == null || s.groups.isEmpty) return const SizedBox.shrink();
    return _espace(
      Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text('Par fournisseur', style: Theme.of(context).textTheme.titleMedium)),
                TextButton(onPressed: () => context.go('/suppliers'), child: const Text('Tous')),
              ],
            ),
            for (final g in s.groups.take(5))
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: int.tryParse(g.key) == null ? null : () => context.push('/suppliers/${g.key}'),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Avatar(g.label),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              g.label,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            ExcludeSemantics(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(99),
                                child: LinearProgressIndicator(value: g.sharePct / 100, minHeight: 5, backgroundColor: C.border, color: C.accent),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(Fmt.euroRond(g.ttc), style: const TextStyle(fontWeight: FontWeight.w700)),
                          Text('${Fmt.nombre(g.sharePct.round())} % · ${g.count} fact.', style: const TextStyle(fontSize: 11, color: C.muted)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            if (s.groups.length > 1 && s.groups.first.sharePct >= 50)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${s.groups.first.label} fait plus de la moitié de vos achats du mois : comparer ses prix peut valoir le coup.',
                  style: const TextStyle(fontSize: 12, color: C.muted),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
