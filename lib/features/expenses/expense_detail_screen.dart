import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../core/format.dart';
import '../../core/photos.dart';
import '../../data/expenses_api.dart';
import '../../data/models.dart';
import '../../data/providers.dart';
import '../../widgets/category_picker.dart';
import '../../widgets/common.dart';
import '../../widgets/write_flow.dart';

/// 06 — Détail d'une dépense : facture jointe, ventilation comptable, paiement, corrections.
class ExpenseDetailScreen extends ConsumerWidget {
  const ExpenseDetailScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(expenseProvider(id));
    final cats = ref.watch(categoryIndexProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(value.value?.number ?? 'Dépense'),
        actions: [
          if (value.value != null)
            PopupMenuButton<String>(
              tooltip: 'Plus d\'actions',
              onSelected: (a) => _action(context, ref, value.value!, a),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'numero', child: Text('Corriger le n° de facture')),
                PopupMenuItem(value: 'categorie', child: Text('Changer la catégorie')),
                PopupMenuItem(value: 'attente', child: Text('Repasser à payer')),
                PopupMenuItem(
                  value: 'supprimer',
                  child: Text('Supprimer la dépense', style: TextStyle(color: C.danger)),
                ),
              ],
            ),
        ],
      ),
      body: AsyncBody<ExpenseDetail>(
        value: value,
        onRetry: () => ref.invalidate(expenseProvider(id)),
        builder: (e) => ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 120),
          children: [
            _Header(e: e),
            const SizedBox(height: 12),
            _Receipt(e: e),
            const SizedBox(height: 12),
            _Breakdown(e: e, cats: cats),
            const SizedBox(height: 12),
            Panel(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Column(
                children: [
                  _Line(
                    icon: Icons.category_outlined,
                    label: 'Catégorie',
                    value: cats[e.category]?.label ?? (e.category == null ? 'À choisir' : '${e.category} (à reclasser)'),
                    warn: cats[e.category] == null,
                    onTap: () => _action(context, ref, e, 'categorie'),
                  ),
                  _Line(
                    icon: Icons.credit_card_rounded,
                    label: 'Moyen de paiement',
                    value: e.paymentMethod?.label ?? 'À renseigner',
                    warn: e.paymentMethod == null,
                    onTap: () => _payer(context, ref, e),
                  ),
                  _Line(
                    icon: Icons.event_available_rounded,
                    label: 'Payée le',
                    value: e.paidAt == null ? 'Pas encore' : Fmt.date(e.paidAt),
                    warn: false,
                    onTap: () => _payer(context, ref, e),
                  ),
                ],
              ),
            ),
            if (e.notes != null) ...[
              const SizedBox(height: 12),
              Panel(
                child: Text(e.notes!, style: const TextStyle(color: C.muted)),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: value.value == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: FilledButton.icon(
                  onPressed: () => _payer(context, ref, value.value!),
                  icon: Icon(value.value!.status == ExpenseStatus.payee ? Icons.edit_calendar_rounded : Icons.check_circle_outline_rounded),
                  label: Text(value.value!.status == ExpenseStatus.payee ? 'Modifier le paiement' : 'Marquer comme payée'),
                ),
              ),
            ),
    );
  }

  Future<void> _payer(BuildContext context, WidgetRef ref, ExpenseDetail e) async {
    final choice = await showModalBottomSheet<(PaymentMethod, DateTime)>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      builder: (_) => _PaySheet(initial: e.paymentMethod, initialDate: Fmt.parseDate(e.paidAt)),
    );
    if (choice == null || !context.mounted) return;
    await runWrite(
      context,
      ref,
      title: 'Marquer comme payée',
      confirmLabel: 'Valider le paiement',
      call: (c) => ref.read(apiProvider).updateExpense(e.id, {'status': 'payee', 'payment_method': choice.$1.code, 'paid_at': Fmt.iso(choice.$2)}, confirm: c),
      details: (_) => [
        const SizedBox(height: 12),
        KeyValue('Moyen', choice.$1.label),
        KeyValue('Date', Fmt.date(Fmt.iso(choice.$2))),
        KeyValue('Montant', Fmt.euro(e.total), bold: true),
      ],
    );
  }

  Future<void> _action(BuildContext context, WidgetRef ref, ExpenseDetail e, String a) async {
    final api = ref.read(apiProvider);
    switch (a) {
      case 'numero':
        final n = await _ask(context, 'N° de la facture du fournisseur', e.invoiceReference ?? '');
        if (n == null || !context.mounted) return;
        await runWrite(
          context,
          ref,
          title: 'Corriger le n° de facture',
          confirmLabel: 'Enregistrer',
          call: (c) => api.updateExpense(e.id, {'supplier_invoice_reference': n}, confirm: c),
        );
      case 'categorie':
        final groups = await ref.read(categoriesProvider.future);
        if (!context.mounted) return;
        final cat = await pickCategory(context, groups, current: e.category);
        if (cat == null || !context.mounted) return;
        await runWrite(
          context,
          ref,
          title: 'Changer la catégorie',
          confirmLabel: 'Enregistrer',
          call: (c) => api.updateExpense(e.id, {'category': cat}, confirm: c),
        );
      case 'attente':
        await runWrite(
          context,
          ref,
          title: 'Repasser à payer',
          confirmLabel: 'Repasser à payer',
          call: (c) => api.updateExpense(e.id, {'status': 'en_attente'}, confirm: c),
        );
      case 'supprimer':
        final ok = await runWrite(
          context,
          ref,
          title: 'Supprimer ${e.number} ?',
          confirmLabel: 'Supprimer définitivement',
          danger: true,
          call: (c) => api.deleteExpense(e.id, confirm: c),
        );
        if (ok && context.mounted) context.pop();
    }
  }

  Future<String?> _ask(BuildContext context, String label, String initial) {
    final ctrl = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(label),
        content: TextField(controller: ctrl, autofocus: true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctrl.text.trim()), child: const Text('OK')),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.e});

  final ExpenseDetail e;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(gradient: C.gradient, borderRadius: BorderRadius.circular(20)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                e.supplierName ?? 'Fournisseur',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ),
            StatusPill(e.status),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          '${Fmt.euro(e.total)} TTC',
          style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(
          'Facture ${e.invoiceReference ?? '—'} · achat du ${Fmt.date(e.purchaseDate)}${e.dueDate != null ? ' · échéance ${Fmt.date(e.dueDate)}' : ''}',
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    ),
  );
}

class _Receipt extends ConsumerWidget {
  const _Receipt({required this.e});

  final ExpenseDetail e;

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    try {
      final url = await ref.read(apiProvider).receiptLink(e.id);
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (err) {
      if (context.mounted) toast(context, messageOf(err), error: true);
    }
  }

  Future<void> _attach(BuildContext context, WidgetRef ref) async {
    final source = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(leading: const Icon(Icons.photo_camera_outlined), title: const Text('Prendre une photo'), onTap: () => Navigator.pop(ctx, 'camera')),
            ListTile(leading: const Icon(Icons.photo_library_outlined), title: const Text('Choisir des photos'), onTap: () => Navigator.pop(ctx, 'gallery')),
            ListTile(leading: const Icon(Icons.picture_as_pdf_outlined), title: const Text('Choisir un PDF'), onTap: () => Navigator.pop(ctx, 'pdf')),
          ],
        ),
      ),
    );
    if (source == null || !context.mounted) return;
    final picker = ref.read(invoicePickerProvider);
    List<InvoicePage> pages;
    try {
      pages = switch (source) {
        'camera' => [?await picker.camera()],
        'gallery' => await picker.gallery(),
        _ => [?await picker.pdf()],
      };
    } catch (err) {
      if (context.mounted) toast(context, messageOf(err), error: true);
      return;
    }
    if (pages.isEmpty || !context.mounted) return;
    await runWrite(
      context,
      ref,
      title: 'Remplacer la facture jointe ?',
      confirmLabel: 'Remplacer',
      call: (c) => ref.read(apiProvider).attachReceipt(e.id, pages: pages, confirm: c),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => Panel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Facture jointe', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        if (e.hasReceipt)
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: C.primarySoft, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.description_outlined, color: C.primary),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('Pièce justificative enregistrée', style: TextStyle(fontWeight: FontWeight.w500)),
              ),
              TextButton(onPressed: () => _open(context, ref), child: const Text('Voir')),
              IconButton(tooltip: 'Remplacer', onPressed: () => _attach(context, ref), icon: const Icon(Icons.sync_rounded)),
            ],
          )
        else
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: C.dangerSoft, borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                const Expanded(
                  child: Text('Aucune facture jointe : votre comptable en a besoin.', style: TextStyle(color: C.danger)),
                ),
                FilledButton(
                  onPressed: () => _attach(context, ref),
                  style: FilledButton.styleFrom(backgroundColor: C.danger, minimumSize: const Size(0, 40)),
                  child: const Text('Joindre'),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

class _Breakdown extends ConsumerWidget {
  const _Breakdown({required this.e, required this.cats});

  final ExpenseDetail e;
  final Map<String, Category> cats;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final by = <String?, double>{};
    for (final i in e.items) {
      final k = i.category ?? e.category;
      by[k] = (by[k] ?? 0) + i.totalHt;
    }
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ventilation comptable', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final entry in by.entries)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Expanded(child: Text(cats[entry.key]?.label ?? (entry.key ?? 'À choisir'))),
                  if (cats[entry.key] != null) ...[Pill(cats[entry.key]!.account), const SizedBox(width: 8)],
                  Text('${Fmt.euro(entry.value)} HT', style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          const Divider(height: 24),
          if (e.items.any((i) => i.id != null))
            const Padding(
              padding: EdgeInsets.only(bottom: 6),
              child: Text('Touchez une ligne pour la relier à une fiche ingrédient.', style: TextStyle(fontSize: 12, color: C.muted)),
            ),
          for (final i in e.items)
            InkWell(
              onTap: i.id == null ? null : () => relierLigne(context, ref, i),
              borderRadius: BorderRadius.circular(8),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Row(
                  children: [
                    Icon(i.ingredientId != null ? Icons.link_rounded : Icons.add_link_rounded, size: 18, color: i.ingredientId != null ? C.primary : C.muted),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('${i.name}  ·  ${Fmt.nombre(i.quantity)} × ${Fmt.euro(i.unitPrice)}', style: const TextStyle(fontSize: 12, color: C.muted)),
                    ),
                    Text(Fmt.euro(i.totalHt), style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 8),
          KeyValue('Total HT', Fmt.euro(e.subtotal)),
          KeyValue('TVA', Fmt.euro(e.tax)),
          KeyValue('Total TTC', Fmt.euro(e.total), bold: true),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.label, required this.value, required this.warn, required this.onTap});

  final IconData icon;
  final String label;
  final String value;
  final bool warn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: C.primary),
    title: Text(label),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.w600, color: warn ? C.warning : C.ink),
        ),
        const Icon(Icons.chevron_right_rounded, color: C.muted),
      ],
    ),
    onTap: onTap,
  );
}

class _PaySheet extends StatefulWidget {
  const _PaySheet({this.initial, this.initialDate});

  final PaymentMethod? initial;
  final DateTime? initialDate;

  @override
  State<_PaySheet> createState() => _PaySheetState();
}

class _PaySheetState extends State<_PaySheet> {
  late PaymentMethod? _method = widget.initial;
  late DateTime _date = widget.initialDate ?? DateTime.now();

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Paiement', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final m in PaymentMethod.values) ChoiceChip(label: Text(m.label), selected: _method == m, onSelected: (_) => setState(() => _method = m)),
            ],
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            icon: const Icon(Icons.event_rounded),
            label: Text('Payée le ${Fmt.date(Fmt.iso(_date))}'),
            onPressed: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: _date,
                firstDate: DateTime(2020),
                lastDate: DateTime.now(),
                locale: const Locale('fr', 'FR'),
              );
              if (d != null) setState(() => _date = d);
            },
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _method == null ? null : () => Navigator.pop(context, (_method!, _date)), child: const Text('Continuer')),
        ],
      ),
    ),
  );
}

/// Choix fait dans la fenêtre de liaison d'une ligne.
typedef _ChoixFiche = ({int? id, String? name, bool unlink, double? quantity, bool updatePrice});

/// Relier une ligne de facture à une fiche ingrédient : propositions, choix, aperçu, accord, exécution.
Future<void> relierLigne(BuildContext context, WidgetRef ref, ExpenseItem i) async {
  final itemId = i.id;
  if (itemId == null) return;
  final api = ref.read(apiProvider);
  final LineLink props;
  try {
    props = await api.linkLineToIngredient(itemId);
  } catch (e) {
    await ref.read(sessionProvider.notifier).onError(e);
    if (context.mounted) toast(context, messageOf(e), error: true);
    return;
  }
  if (!context.mounted) return;
  final choix = await showModalBottomSheet<_ChoixFiche>(
    context: context,
    showDragHandle: true,
    backgroundColor: Colors.white,
    isScrollControlled: true,
    builder: (_) => LinkSheet(ligne: i, link: props),
  );
  if (choix == null || !context.mounted) return;
  LineLink? dernier;
  await runWrite(
    context,
    ref,
    title: choix.unlink ? 'Délier la ligne' : 'Relier à « ${choix.name} »',
    confirmLabel: choix.unlink ? 'Délier' : 'Relier',
    call: (c) async {
      final r = await api.linkLineToIngredient(
        itemId,
        ingredientId: choix.id,
        unlink: choix.unlink,
        ingredientQuantity: choix.quantity,
        updatePrice: choix.updatePrice,
        confirm: c,
      );
      dernier = r;
      return WriteResult(applied: r.applied, message: r.message ?? '');
    },
    details: (_) => [
      const SizedBox(height: 12),
      KeyValue('Ligne', i.name),
      if (choix.updatePrice && dernier?.newPrice != null)
        KeyValue('Prix de la fiche', '${Fmt.euro(dernier?.oldPrice)} → ${Fmt.euro(dernier?.newPrice)} / ${dernier?.priceUnit ?? 'unité'}', bold: true),
      if (dernier?.priceReason != null)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(dernier!.priceReason!, style: const TextStyle(color: C.warning)),
        ),
      if (!choix.unlink && !choix.updatePrice)
        const Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text('Le prix de la fiche ne change pas.', style: TextStyle(color: C.muted)),
        ),
    ],
  );
}

/// Fenêtre de choix de la fiche ingrédient d'une ligne de facture.
class LinkSheet extends StatefulWidget {
  const LinkSheet({super.key, required this.ligne, required this.link});

  final ExpenseItem ligne;
  final LineLink link;

  @override
  State<LinkSheet> createState() => _LinkSheetState();
}

class _LinkSheetState extends State<LinkSheet> {
  int? _id;
  bool _prix = false;
  final _contenance = TextEditingController();

  @override
  void initState() {
    super.initState();
    _id = widget.link.linkedId ?? (widget.link.suggestions.isNotEmpty ? widget.link.suggestions.first.id : null);
    if (widget.ligne.ingredientQuantity != null) _contenance.text = Fmt.nombre(widget.ligne.ingredientQuantity!);
  }

  @override
  void dispose() {
    _contenance.dispose();
    super.dispose();
  }

  IngredientSuggestion? get _fiche => widget.link.suggestions.where((s) => s.id == _id).firstOrNull;

  @override
  Widget build(BuildContext context) {
    final l = widget.link;
    final fiche = _fiche;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Relier « ${widget.ligne.name} »', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              l.linkedName != null ? 'Reliée aujourd\'hui à « ${l.linkedName} ».' : 'Choisissez la fiche ingrédient achetée sur cette ligne.',
              style: const TextStyle(color: C.muted),
            ),
            const SizedBox(height: 12),
            if (l.suggestions.isEmpty)
              const Text('Aucune fiche proche. Créez la fiche ingrédient dans FoodEatUp, puis revenez ici.')
            else
              RadioGroup<int>(
                groupValue: _id,
                onChanged: (v) => setState(() => _id = v),
                child: Column(
                  children: [
                    for (final s in l.suggestions)
                      RadioListTile<int>(
                        value: s.id,
                        contentPadding: EdgeInsets.zero,
                        title: Text(s.name),
                        subtitle: Text(
                          [
                            if (s.unit != null) 'en ${s.unit}',
                            if (s.pricePerUnit != null) '${Fmt.euro(s.pricePerUnit)} / ${s.priceUnit ?? 'unité'}',
                          ].join(' · '),
                        ),
                      ),
                  ],
                ),
              ),
            if (fiche != null) ...[
              const SizedBox(height: 8),
              TextField(
                controller: _contenance,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Contenance (facultatif)',
                  helperText: 'Combien de ${fiche.unit ?? 'unités'} dans 1 ${widget.ligne.unit ?? 'unité'} de la facture (colis, carton).',
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _prix,
                onChanged: (v) => setState(() => _prix = v),
                title: const Text('Reporter le prix payé sur la fiche'),
                subtitle: const Text('Le coût des recettes suit ce prix.'),
              ),
            ],
            const SizedBox(height: 12),
            FilledButton(
              onPressed: fiche == null
                  ? null
                  : () => Navigator.pop<_ChoixFiche>(context, (
                      id: fiche.id,
                      name: fiche.name,
                      unlink: false,
                      quantity: double.tryParse(_contenance.text.replaceAll(',', '.').replaceAll(' ', '')),
                      updatePrice: _prix,
                    )),
              child: const Text('Continuer'),
            ),
            if (l.linkedId != null)
              TextButton(
                onPressed: () => Navigator.pop<_ChoixFiche>(context, (id: null, name: null, unlink: true, quantity: null, updatePrice: false)),
                child: const Text('Délier la ligne'),
              ),
          ],
        ),
      ),
    );
  }
}
