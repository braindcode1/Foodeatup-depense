import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../core/format.dart';
import '../../data/models.dart';
import '../../data/providers.dart';
import '../../widgets/common.dart';
import '../expenses/expense_row_tile.dart';
import 'dashboard_stats.dart';

/// 02 — Tableau de bord : dépenses du mois (`expense_stats`), à payer, factures manquantes, dernières dépenses.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider).value;
    final month = ref.watch(monthProvider);
    final stats = ref.watch(statsProvider(month));
    final previous = ref.watch(statsProvider(Fmt.moisPrecedent(month)));
    final latest = ref.watch(latestExpensesProvider);

    Future<void> reload() async {
      ref.read(dataVersionProvider.notifier).bump();
      await ref
          .read(statsProvider(month).future)
          .catchError((_) => const ExpenseStats(count: 0, totalHt: 0, totalTva: 0, totalTtc: 0, paidTtc: 0, toPayTtc: 0, missingReceipts: 0, groups: []));
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: reload,
          child: ListView(
            key: const Key('accueil'),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
            children: [
              Row(
                children: [
                  Image.asset('assets/images/logo.png', height: 20, semanticLabel: 'FoodEatUp'),
                  const Spacer(),
                  if (session?.demo ?? false) const Flexible(flex: 3, child: DemoBadge()),
                  IconButton(tooltip: 'Réglages', onPressed: () => context.push('/settings'), icon: const Icon(Icons.settings_outlined)),
                ],
              ),
              const SizedBox(height: 12),
              Text(session?.establishment?.name ?? 'Mon restaurant', style: Theme.of(context).textTheme.headlineSmall),
              _MonthPicker(month: month),
              const SizedBox(height: 12),
              AsyncBody<ExpenseStats>(
                value: stats,
                onRetry: () => ref.invalidate(statsProvider(month)),
                builder: (s) => Column(
                  children: [
                    _Hero(stats: s, previous: previous.value, month: month),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _Kpi(
                            icon: Icons.schedule_rounded,
                            color: C.warning,
                            background: C.warningSoft,
                            label: 'À payer',
                            value: Fmt.euro(s.toPayTtc),
                            onTap: () => context.go('/expenses?status=en_attente'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _Kpi(
                            icon: Icons.attach_file_rounded,
                            color: C.danger,
                            background: C.dangerSoft,
                            label: 'Factures manquantes',
                            value: '${s.missingReceipts}',
                            onTap: () => context.go('/expenses?receipt=0'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _Kpi(
                            icon: Icons.check_circle_outline_rounded,
                            color: C.success,
                            background: C.successSoft,
                            label: 'Déjà payé',
                            value: Fmt.euro(s.paidTtc),
                            onTap: () => context.go('/expenses?status=payee'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _Kpi(
                            icon: Icons.receipt_rounded,
                            color: C.primary,
                            background: C.primarySoft,
                            label: 'Facture moyenne',
                            value: s.count == 0 ? '—' : Fmt.euro(s.totalTtc / s.count),
                            onTap: () => context.go('/expenses'),
                          ),
                        ),
                      ],
                    ),
                    const DueSoonPanel(),
                    SalesRatioPanel(month: month),
                    const PriceAlertsPanel(),
                    TrendPanel(month: month),
                    TopSuppliersPanel(month: month),
                    VatPanel(vat: s.vat, month: month),
                    if (s.groups.isNotEmpty) ...[const SizedBox(height: 12), _Categories(groups: s.groups)],
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: Text('Dernières dépenses', style: Theme.of(context).textTheme.titleMedium)),
                  TextButton(onPressed: () => context.go('/expenses'), child: const Text('Voir tout')),
                ],
              ),
              AsyncBody<List<ExpenseRow>>(
                value: latest,
                onRetry: () => ref.invalidate(latestExpensesProvider),
                builder: (list) => list.isEmpty
                    ? EmptyState(
                        icon: Icons.receipt_long_rounded,
                        title: 'Aucune dépense pour le moment',
                        text: 'Photographiez votre première facture fournisseur.',
                        action: FilledButton.icon(
                          onPressed: () => context.push('/scan'),
                          icon: const Icon(Icons.photo_camera_outlined),
                          label: const Text('Scanner une facture'),
                        ),
                      )
                    : Column(
                        children: [
                          for (final e in list) ...[ExpenseRowTile(expense: e, onTap: () => context.push('/expenses/${e.id}')), const SizedBox(height: 10)],
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MonthPicker extends ConsumerWidget {
  const _MonthPicker({required this.month});

  final String month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCurrent = month == Fmt.moisCourant();
    return Row(
      children: [
        IconButton(
          tooltip: 'Mois précédent',
          onPressed: () => ref.read(monthProvider.notifier).set(Fmt.moisPrecedent(month)),
          icon: const Icon(Icons.chevron_left_rounded),
        ),
        Flexible(
          child: Text(
            'Dépenses de ${Fmt.mois(month)}',
            style: const TextStyle(color: C.muted),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        IconButton(
          tooltip: 'Mois suivant',
          onPressed: isCurrent ? null : () => ref.read(monthProvider.notifier).set(Fmt.moisSuivant(month)),
          icon: const Icon(Icons.chevron_right_rounded),
        ),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.stats, required this.previous, required this.month});

  final ExpenseStats stats;
  final ExpenseStats? previous;
  final String month;

  @override
  Widget build(BuildContext context) {
    final p = previous?.totalTtc ?? 0;
    final variation = p > 0 ? ((stats.totalTtc - p) / p * 100).round() : null;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(gradient: C.gradient, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Dépenses du mois (TTC)', style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 6),
          Text(
            Fmt.euro(stats.totalTtc),
            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (variation != null)
                Pill('${variation > 0 ? '+' : ''}$variation % vs ${Fmt.mois(Fmt.moisPrecedent(month)).split(' ').first}', color: C.ink, background: C.accent),
              Text('HT ${Fmt.euro(stats.totalHt)} · TVA ${Fmt.euro(stats.totalTva)}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              Text('${stats.count} facture${stats.count > 1 ? 's' : ''}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi({required this.icon, required this.color, required this.background, required this.label, required this.value, required this.onTap});

  final IconData icon;
  final Color color;
  final Color background;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Panel(
    onTap: onTap,
    padding: const EdgeInsets.all(14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(fontSize: 12, color: C.muted)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      ],
    ),
  );
}

class _Categories extends StatelessWidget {
  const _Categories({required this.groups});

  final List<StatsGroup> groups;

  static const _colors = [C.primary, C.accent, C.navy, Color(0xFF66B0FF), Color(0xFF8A9BB4)];

  @override
  Widget build(BuildContext context) {
    final max = groups.map((g) => g.ttc).fold<double>(0, (a, b) => a > b ? a : b);
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Par catégorie', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          for (final (i, g) in groups.take(6).indexed) ...[
            Row(
              children: [
                Expanded(
                  child: Text('${g.label}${g.account != null ? ' · ${g.account}' : ''}', style: const TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis),
                ),
                Text(Fmt.euroRond(g.ttc), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 6),
            // La ligne au-dessus dit déjà le montant : la barre est décorative.
            ExcludeSemantics(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(value: max == 0 ? 0 : g.ttc / max, minHeight: 6, backgroundColor: C.border, color: _colors[i % _colors.length]),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
