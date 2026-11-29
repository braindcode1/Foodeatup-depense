import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart';
import '../../app/theme.dart';
import '../../data/models.dart';
import '../../data/providers.dart';
import '../../widgets/common.dart';

/// 06 — Fournisseurs : liste, recherche, ajout.
class SuppliersScreen extends ConsumerStatefulWidget {
  const SuppliersScreen({super.key});

  @override
  ConsumerState<SuppliersScreen> createState() => _SuppliersScreenState();
}

class _SuppliersScreenState extends ConsumerState<SuppliersScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(suppliersProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Fournisseurs')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add-supplier',
        onPressed: () => showSupplierForm(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Ajouter'),
      ),
      body: AsyncBody<List<Supplier>>(
        value: value,
        onRetry: () => ref.invalidate(suppliersProvider),
        builder: (list) {
          final q = _q.toLowerCase();
          final shown = q.isEmpty ? list : list.where((s) => s.name.toLowerCase().contains(q) || (s.city ?? '').toLowerCase().contains(q)).toList();
          return RefreshIndicator(
            onRefresh: () => ref.refresh(suppliersProvider.future),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
              children: [
                TextField(
                  decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Rechercher un fournisseur', isDense: true),
                  onChanged: (v) => setState(() => _q = v.trim()),
                ),
                const SizedBox(height: 12),
                if (shown.isEmpty)
                  EmptyState(
                    icon: Icons.local_shipping_outlined,
                    title: list.isEmpty ? 'Aucun fournisseur' : 'Aucun résultat',
                    text: list.isEmpty ? 'Ils sont créés tout seuls quand vous scannez une facture.' : 'Essayez un autre nom.',
                  ),
                for (final s in shown)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Panel(
                      onTap: () => context.push('/suppliers/${s.id}'),
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Avatar(s.name),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.name,
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  [s.city, if (s.siret != null) 'SIRET ${s.siret}'].whereType<String>().join(' · '),
                                  style: const TextStyle(fontSize: 12, color: C.muted),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          if (s.siret == null) const Pill('SIRET à compléter', color: C.warning, background: C.warningSoft),
                          const Icon(Icons.chevron_right_rounded, color: C.muted),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Fiche d'un fournisseur : ajout (pas d'aperçu côté serveur) ou modification (aperçu puis confirmation).
Future<void> showSupplierForm(BuildContext context, WidgetRef ref, {Supplier? supplier}) async {
  final fields = <String, TextEditingController>{
    'name': TextEditingController(text: supplier?.name ?? ''),
    'siret': TextEditingController(text: supplier?.siret ?? ''),
    'vat_number': TextEditingController(text: supplier?.vatNumber ?? ''),
    'email': TextEditingController(text: supplier?.email ?? ''),
    'phone': TextEditingController(text: supplier?.phone ?? ''),
    'address': TextEditingController(text: supplier?.address ?? ''),
    'postal_code': TextEditingController(text: supplier?.postalCode ?? ''),
    'city': TextEditingController(text: supplier?.city ?? ''),
  };
  const labels = {
    'name': 'Nom',
    'siret': 'SIRET (14 chiffres)',
    'vat_number': 'N° de TVA',
    'email': 'E-mail',
    'phone': 'Téléphone',
    'address': 'Adresse',
    'postal_code': 'Code postal',
    'city': 'Ville',
  };
  final saved = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: Colors.white,
    builder: (ctx) => _SupplierForm(ref: ref, supplier: supplier, fields: fields, labels: labels),
  );
  for (final c in fields.values) {
    c.dispose();
  }
  if (saved == true && context.mounted) ref.read(dataVersionProvider.notifier).bump();
}

class _SupplierForm extends StatefulWidget {
  const _SupplierForm({required this.ref, required this.supplier, required this.fields, required this.labels});

  final WidgetRef ref;
  final Supplier? supplier;
  final Map<String, TextEditingController> fields;
  final Map<String, String> labels;

  @override
  State<_SupplierForm> createState() => _SupplierFormState();
}

class _SupplierFormState extends State<_SupplierForm> {
  bool _busy = false;
  String? _error;

  Map<String, dynamic> _values() {
    final out = <String, dynamic>{};
    for (final e in widget.fields.entries) {
      final v = e.value.text.trim();
      final before = switch (e.key) {
        'name' => widget.supplier?.name,
        'siret' => widget.supplier?.siret,
        'vat_number' => widget.supplier?.vatNumber,
        'email' => widget.supplier?.email,
        'phone' => widget.supplier?.phone,
        'address' => widget.supplier?.address,
        'postal_code' => widget.supplier?.postalCode,
        'city' => widget.supplier?.city,
        _ => null,
      };
      if (widget.supplier == null ? v.isNotEmpty : v != (before ?? '')) out[e.key] = v;
    }
    return out;
  }

  String? _check(Map<String, dynamic> v) {
    if (widget.supplier == null && (v['name'] ?? '').toString().isEmpty) return 'Le nom est obligatoire.';
    final siret = (v['siret'] ?? '').toString().replaceAll(' ', '');
    if (siret.isNotEmpty && !RegExp(r'^\d{14}$').hasMatch(siret)) return 'Le SIRET compte 14 chiffres.';
    final mail = (v['email'] ?? '').toString();
    if (mail.isNotEmpty && !mail.contains('@')) return 'Adresse e-mail illisible.';
    return null;
  }

  Future<void> _save() async {
    final v = _values();
    final err = _check(v);
    if (err != null) return setState(() => _error = err);
    if (v.isEmpty) return Navigator.pop(context, false);
    setState(() {
      _busy = true;
      _error = null;
    });
    final api = widget.ref.read(apiProvider);
    try {
      if (widget.supplier == null) {
        await api.createSupplier(v);
        if (mounted) {
          toast(context, 'Fournisseur ajouté.');
          Navigator.pop(context, true);
        }
        return;
      }
      final preview = await api.updateSupplier(widget.supplier!.id, v);
      if (!mounted) return;
      if (!preview.applied) {
        final ok = await confirmSheet(
          context,
          title: 'Enregistrer les changements ?',
          message: preview.message.isEmpty ? 'Vérifiez avant de valider.' : preview.message,
          confirmLabel: 'Enregistrer',
        );
        if (!ok || !mounted) return;
        await api.updateSupplier(widget.supplier!.id, v, confirm: true);
      }
      if (mounted) {
        toast(context, 'Fournisseur mis à jour.');
        Navigator.pop(context, true);
      }
    } catch (e) {
      await widget.ref.read(sessionProvider.notifier).onError(e);
      if (mounted) setState(() => _error = messageOf(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(20, 0, 20, MediaQuery.viewInsetsOf(context).bottom + 20),
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.supplier == null ? 'Nouveau fournisseur' : 'Modifier ${widget.supplier!.name}', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          const Text('Le SIRET et le n° de TVA sont demandés par votre expert-comptable.', style: TextStyle(fontSize: 12, color: C.muted)),
          const SizedBox(height: 14),
          if (_error != null) ...[Banner2(_error!, danger: true), const SizedBox(height: 10)],
          for (final e in widget.fields.entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TextField(
                controller: e.value,
                keyboardType: switch (e.key) {
                  'email' => TextInputType.emailAddress,
                  'phone' => TextInputType.phone,
                  'siret' || 'postal_code' => TextInputType.number,
                  _ => TextInputType.text,
                },
                decoration: InputDecoration(labelText: widget.labels[e.key], isDense: true),
              ),
            ),
          const SizedBox(height: 6),
          FilledButton(onPressed: _busy ? null : _save, child: Text(_busy ? 'Enregistrement…' : 'Enregistrer')),
        ],
      ),
    ),
  );
}
