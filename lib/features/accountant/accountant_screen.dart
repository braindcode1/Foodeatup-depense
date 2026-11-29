import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../core/format.dart';
import '../../data/models.dart';
import '../../data/providers.dart';
import '../../widgets/common.dart';
import '../../widgets/write_flow.dart';

/// 08 — Comptable : ce qui manque avant d'envoyer le mois, rangement automatique, envoi.
class AccountantScreen extends ConsumerWidget {
  const AccountantScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(monthProvider);
    final value = ref.watch(accountantCheckProvider(month));
    final api = ref.watch(apiProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Pour le comptable')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(accountantCheckProvider(month).future),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: 'Mois précédent',
                  onPressed: () => ref.read(monthProvider.notifier).set(Fmt.moisPrecedent(month)),
                  icon: const Icon(Icons.chevron_left_rounded),
                ),
                Expanded(
                  child: Text(Fmt.mois(month), textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
                ),
                IconButton(
                  tooltip: 'Mois suivant',
                  onPressed: month == Fmt.moisCourant() ? null : () => ref.read(monthProvider.notifier).set(Fmt.moisSuivant(month)),
                  icon: const Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
            const SizedBox(height: 8),
            AsyncBody<AccountantCheck>(
              value: value,
              onRetry: () => ref.invalidate(accountantCheckProvider(month)),
              builder: (c) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Panel(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${c.ready} / ${c.total} dépenses prêtes', style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            minHeight: 10,
                            value: c.total == 0 ? 0 : c.ready / c.total,
                            backgroundColor: C.border,
                            color: c.blocking > 0 ? C.warning : C.success,
                            semanticsLabel: 'Dépenses prêtes',
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (c.blocking > 0)
                          Text(
                            '${c.blocking} dépense${c.blocking > 1 ? 's' : ''} à compléter avant l\'envoi.',
                            style: const TextStyle(color: C.warning, fontWeight: FontWeight.w600),
                          )
                        else if (c.total > 0)
                          const Text(
                            'Tout est prêt pour votre expert-comptable.',
                            style: TextStyle(color: C.success, fontWeight: FontWeight.w600),
                          ),
                        if (c.note != null) ...[const SizedBox(height: 6), Text(c.note!, style: const TextStyle(fontSize: 12, color: C.muted))],
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.auto_fix_high_rounded, size: 18),
                          label: const Text('Ranger auto.'),
                          onPressed: c.total == 0 ? null : () => _categorize(context, ref, month),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          icon: const Icon(Icons.send_rounded, size: 18),
                          label: const Text('Envoyer'),
                          onPressed: c.total == 0
                              ? null
                              : () => runWrite(
                                  context,
                                  ref,
                                  call: (confirm) => api.sendToAccountant(month, confirm: confirm),
                                  title: 'Envoyer ${Fmt.mois(month)} à l\'expert-comptable ?',
                                  confirmLabel: 'Envoyer',
                                  details: (p) => [
                                    const SizedBox(height: 12),
                                    if (p.data['destinataire'] != null) KeyValue('Destinataire', '${p.data['destinataire']}'),
                                    if (p.data['factures'] != null) KeyValue('Factures', '${p.data['factures']}'),
                                    if (toInt(p.data['sans_facture_jointe']) case final n? when n > 0) KeyValue('Sans facture jointe', '$n'),
                                    if (p.data['total_ttc'] != null) KeyValue('Total TTC', Fmt.euro(toDouble(p.data['total_ttc'])), bold: true),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (c.rows.isNotEmpty) ...[
                    Text('À compléter', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    for (final r in c.rows)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Panel(
                          onTap: () => context.push('/expenses/${r.expenseId}'),
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(r.supplier ?? r.number, style: const TextStyle(fontWeight: FontWeight.w600)),
                                  ),
                                  Text(Fmt.euro(r.ttc), style: const TextStyle(fontWeight: FontWeight.w700)),
                                ],
                              ),
                              Text('${r.number} · ${Fmt.date(r.date)}', style: const TextStyle(fontSize: 12, color: C.muted)),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  for (final m in r.missing)
                                    Pill(m.text, color: m.blocking ? C.danger : C.warning, background: m.blocking ? C.dangerSoft : C.warningSoft),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                  if (c.byAccount.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text('Par compte comptable', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Panel(child: Column(children: [for (final a in c.byAccount) KeyValue('${a.account} · ${a.label} (${a.count})', Fmt.euro(a.ht))])),
                    const SizedBox(height: 6),
                    const Text(
                      'Montants HT. Les comptes sont des propositions, à valider avec votre expert-comptable.',
                      style: TextStyle(fontSize: 12, color: C.muted),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _categorize(BuildContext context, WidgetRef ref, String month) async {
    final api = ref.read(apiProvider);
    final cats = ref.read(categoryIndexProvider);
    try {
      final preview = await api.categorize(month);
      if (!context.mounted) return;
      if (preview.proposals.isEmpty) {
        toast(context, preview.withoutProposal > 0 ? 'Aucune proposition sûre : rangez ces dépenses à la main.' : 'Tout est déjà rangé.');
        return;
      }
      final ok = await confirmSheet(
        context,
        title: 'Ranger ${preview.proposals.length} dépense${preview.proposals.length > 1 ? 's' : ''} ?',
        message: 'FoodEatUp propose ces catégories d\'après vos habitudes et le fournisseur.',
        confirmLabel: 'Ranger',
        details: [
          const SizedBox(height: 10),
          for (final p in preview.proposals)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text('${p.supplier ?? p.number} → ${cats[p.proposed]?.label ?? p.proposed ?? '?'}', style: const TextStyle(fontSize: 13)),
            ),
        ],
      );
      if (!ok || !context.mounted) return;
      final done = await api.categorize(month, confirm: true);
      ref.read(dataVersionProvider.notifier).bump();
      if (context.mounted) toast(context, done.message.isEmpty ? 'Dépenses rangées.' : done.message);
    } catch (e) {
      await ref.read(sessionProvider.notifier).onError(e);
      if (context.mounted) toast(context, messageOf(e), error: true);
    }
  }
}
