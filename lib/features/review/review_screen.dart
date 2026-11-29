import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../core/format.dart';
import '../../data/models.dart';
import '../../data/providers.dart';
import '../../widgets/category_picker.dart';
import '../../widgets/common.dart';
import '../scanner/lot_factures.dart';

/// 04 — Vérifier : l'aperçu lu sur la facture. On corrige si besoin, puis `save_scanned_expense`
/// (aperçu, puis `confirm: true`). La photo n'est jamais renvoyée : c'est le `scan_id` qui sert.
class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key, required this.preview});

  final ScanPreview preview;

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  late final _number = TextEditingController(text: widget.preview.invoiceNumber ?? '');
  late List<ExpenseItem> _lines = widget.preview.lines;
  late String? _category = widget.preview.category;
  late DateTime? _date = Fmt.parseDate(widget.preview.purchaseDate);
  bool _paid = false;
  PaymentMethod? _method;
  bool _saving = false;
  String? _error;

  ScanPreview get p => widget.preview;

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  Map<String, dynamic> _corrections() => {
    'invoice_number': _number.text.trim(),
    if (_date != null) 'purchase_date': Fmt.iso(_date!),
    if (_category != null) 'category': _category,
    'status': _paid ? 'payee' : 'en_attente',
    if (_paid && _method != null) 'payment_method': _method!.code,
    if (_lines != p.lines) 'items': [for (final l in _lines) l.toArgs()],
  };

  Future<void> _save() async {
    if (_number.text.trim().isEmpty) {
      setState(() => _error = 'Le numéro de la facture est obligatoire : il évite d\'enregistrer deux fois la même.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final api = ref.read(apiProvider);
    try {
      final preview = await api.saveScanned(p.scanId, _corrections());
      final manque = preview.data['a_completer'];
      if (manque is List && manque.isNotEmpty) {
        setState(() => _error = 'Il manque : ${manque.join(', ')}.');
        return;
      }
      if (!mounted) return;
      final ok = await confirmSheet(
        context,
        title: 'Enregistrer la dépense ?',
        message: 'La dépense sera créée avec sa facture jointe.',
        confirmLabel: 'Enregistrer',
        details: [
          const SizedBox(height: 12),
          KeyValue('Fournisseur', p.supplier.existingName ?? '${p.supplier.name ?? '?'} (nouveau)'),
          KeyValue('Facture', _number.text.trim()),
          KeyValue('Total TTC', Fmt.euro(p.ttc), bold: true),
        ],
      );
      if (!ok || !mounted) return;
      final done = await api.saveScanned(p.scanId, _corrections(), confirm: true);
      ref.read(dataVersionProvider.notifier).bump();
      if (!mounted) return;
      toast(context, done.message.isEmpty ? 'Dépense enregistrée.' : done.message);
      if (_dansLeLot) {
        _suivante(enregistree: true);
        return;
      }
      final id = done.data['expense_id'];
      if (id is int) {
        context.pushReplacement('/expenses/$id');
      } else {
        context.pop();
      }
    } catch (e) {
      await ref.read(sessionProvider.notifier).onError(e);
      if (mounted) setState(() => _error = messageOf(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  bool get _dansLeLot => ref.read(lotFacturesProvider)?.courante?.scanId == p.scanId;

  /// Facture suivante de la pile, ou bilan à la fin.
  void _suivante({required bool enregistree}) {
    final next = ref.read(lotFacturesProvider.notifier).avancer(enregistree: enregistree);
    if (next != null) {
      context.pushReplacement('/review', extra: next);
      return;
    }
    final lot = ref.read(lotFacturesProvider);
    ref.read(lotFacturesProvider.notifier).vider();
    if (lot != null) {
      final parts = [
        '${lot.enregistrees} enregistrée${lot.enregistrees > 1 ? 's' : ''}',
        if (lot.passees > 0) '${lot.passees} passée${lot.passees > 1 ? 's' : ''}',
        if (lot.echecs > 0) '${lot.echecs} non lue${lot.echecs > 1 ? 's' : ''}',
      ];
      toast(context, 'Pile terminée : ${parts.join(', ')}.');
    }
    context.go('/expenses');
  }

  Future<void> _lineCategory(int i) async {
    final groups = await ref.read(categoriesProvider.future);
    if (!mounted) return;
    final c = await pickCategory(context, groups, current: _lines[i].category);
    if (c == null) return;
    setState(() => _lines = [for (final (j, l) in _lines.indexed) j == i ? l.copyWith(category: c) : l]);
  }

  Future<void> _mainCategory() async {
    final groups = await ref.read(categoriesProvider.future);
    if (!mounted) return;
    final c = await pickCategory(context, groups, current: _category);
    if (c != null) setState(() => _category = c);
  }

  @override
  Widget build(BuildContext context) {
    final cats = ref.watch(categoryIndexProvider);
    final expired = p.expired(DateTime.now());
    final s = p.supplier;
    final blocked = p.duplicateNumber != null || expired;
    final lot = ref.watch(lotFacturesProvider);
    final enLot = lot?.courante?.scanId == p.scanId;
    return Scaffold(
      appBar: AppBar(
        title: Text(enLot ? 'Facture ${lot!.index + 1} sur ${lot.total}' : 'Vérifier la facture'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Pill('Lu par l\'IA', icon: Icons.auto_awesome_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 140),
        children: [
          const Text('Rien n\'est enregistré avant votre accord.', style: TextStyle(color: C.muted, fontSize: 12)),
          const SizedBox(height: 12),
          if (p.duplicateNumber != null) ...[
            Banner2('Doublon : cette facture est déjà enregistrée (${p.duplicateNumber} du ${Fmt.date(p.duplicateDate)}).', danger: true),
            const SizedBox(height: 10),
          ],
          if (expired) ...[
            const Banner2('Lecture expirée : elle n\'est valable que 2 h. Reprenez la photo pour enregistrer.', danger: true),
            const SizedBox(height: 10),
          ],
          for (final w in p.warnings) ...[Banner2(w), const SizedBox(height: 10)],
          if (p.readTtc != null && (p.readTtc! - p.ttc).abs() > 0.02) ...[
            Banner2('Le total lu sur la facture (${Fmt.euro(p.readTtc)}) diffère du total calculé (${Fmt.euro(p.ttc)}) : vérifiez les lignes.'),
            const SizedBox(height: 10),
          ],
          if (_error != null) ...[Banner2(_error!, danger: true), const SizedBox(height: 10)],
          Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Avatar(s.existingName ?? s.name ?? '?'),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.existingName ?? s.name ?? 'Fournisseur non lu', style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(
                            s.existingId != null
                                ? 'Fournisseur existant · reconnu par ${s.matchedBy == 'siret' ? 'son SIRET' : 'son nom'}'
                                : 'Nouveau fournisseur · sera créé${s.siret != null ? ' (SIRET ${s.siret})' : ''}',
                            style: const TextStyle(fontSize: 12, color: C.muted),
                          ),
                        ],
                      ),
                    ),
                    s.existingId != null ? const Pill('Existant', color: C.success, background: C.successSoft) : const Pill('Nouveau'),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _number,
                  decoration: const InputDecoration(labelText: 'N° de facture', isDense: true),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.event_rounded, size: 18),
                        label: Text(_date == null ? 'Date à choisir' : 'Achat du ${Fmt.date(Fmt.iso(_date!))}'),
                        onPressed: () async {
                          final d = await showDatePicker(
                            context: context,
                            initialDate: _date ?? DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime.now(),
                            locale: const Locale('fr', 'FR'),
                          );
                          if (d != null) setState(() => _date = d);
                        },
                      ),
                    ),
                  ],
                ),
                if (p.dueDate != null) ...[
                  const SizedBox(height: 6),
                  Text('Échéance : ${Fmt.date(p.dueDate)}', style: const TextStyle(fontSize: 12, color: C.muted)),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Lignes lues (${_lines.length})', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                for (final (i, l) in _lines.indexed)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                              Text(
                                '${Fmt.nombre(l.quantity)}${l.unit != null ? ' ${l.unit}' : ''} × ${Fmt.euro(l.unitPrice)} HT · TVA ${Fmt.taux(l.taxRate)}',
                                style: const TextStyle(fontSize: 12, color: C.muted),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(Fmt.euro(l.totalHt), style: const TextStyle(fontWeight: FontWeight.w700)),
                            const SizedBox(height: 4),
                            ActionChip(
                              visualDensity: VisualDensity.compact,
                              label: Text(cats[l.category ?? _category]?.label ?? 'Catégorie ?', style: const TextStyle(fontSize: 11)),
                              onPressed: () => _lineCategory(i),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Panel(
            child: Column(
              children: [
                KeyValue('Total HT', Fmt.euro(p.ht)),
                for (final r in p.byRate) KeyValue('TVA ${Fmt.taux(r.rate)}', Fmt.euro(r.tva)),
                KeyValue('Total TTC', Fmt.euro(p.ttc), bold: true),
                const Divider(height: 24),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Catégorie de la dépense'),
                  subtitle: p.categoryReason == null ? null : Text(p.categoryReason!, style: const TextStyle(fontSize: 12)),
                  trailing: Text(
                    cats[_category]?.label ?? 'À choisir',
                    style: TextStyle(fontWeight: FontWeight.w600, color: cats[_category] == null ? C.warning : C.primary),
                  ),
                  onTap: _mainCategory,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Déjà payée'), value: _paid, onChanged: (v) => setState(() => _paid = v)),
                if (_paid)
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final m in PaymentMethod.values)
                        ChoiceChip(label: Text(m.label), selected: _method == m, onSelected: (_) => setState(() => _method = m)),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Row(
            children: [
              enLot
                  ? OutlinedButton(onPressed: _saving ? null : () => _suivante(enregistree: false), child: const Text('Passer'))
                  : OutlinedButton(onPressed: _saving ? null : () => context.pushReplacement('/scan'), child: const Text('Reprendre')),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: _saving || blocked ? null : _save,
                  child: Text(_saving ? 'Enregistrement…' : (enLot && lot!.index + 1 < lot.total ? 'Enregistrer et suivante' : 'Enregistrer la dépense')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
