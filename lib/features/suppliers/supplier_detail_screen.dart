import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/theme.dart';
import '../../core/format.dart';
import '../../data/models.dart';
import '../../data/providers.dart';
import '../../widgets/common.dart';
import '../expenses/expense_row_tile.dart';
import 'suppliers_screen.dart';

/// 07 — Fiche fournisseur : coordonnées, produits achetés, dernières factures.
class SupplierDetailScreen extends ConsumerWidget {
  const SupplierDetailScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(supplierProvider(id));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fournisseur'),
        actions: [
          if (value.hasValue)
            IconButton(
              tooltip: 'Modifier',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => showSupplierForm(context, ref, supplier: value.value),
            ),
        ],
      ),
      body: AsyncBody<Supplier>(
        value: value,
        onRetry: () => ref.invalidate(supplierProvider(id)),
        builder: (s) => ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
          children: [
            Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Avatar(s.name, size: 52),
                      const SizedBox(width: 14),
                      Expanded(child: Text(s.name, style: Theme.of(context).textTheme.titleLarge)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  KeyValue('SIRET', s.siret ?? 'À compléter'),
                  KeyValue('N° de TVA', s.vatNumber ?? 'À compléter'),
                  KeyValue(
                    'Adresse',
                    [
                      s.address,
                      [s.postalCode, s.city].whereType<String>().join(' '),
                    ].whereType<String>().where((x) => x.isNotEmpty).join(', '),
                  ),
                  if (s.siret == null || s.vatNumber == null) ...[
                    const SizedBox(height: 8),
                    const Banner2('Complétez le SIRET et le n° de TVA : votre expert-comptable en a besoin.'),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      if (s.phone != null)
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.call_outlined, size: 18),
                            label: const Text('Appeler'),
                            onPressed: () => launchUrl(Uri.parse('tel:${s.phone}')),
                          ),
                        ),
                      if (s.phone != null && s.email != null) const SizedBox(width: 10),
                      if (s.email != null)
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.mail_outline, size: 18),
                            label: const Text('E-mail'),
                            onPressed: () => launchUrl(Uri.parse('mailto:${s.email}')),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('Produits achetés', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _Products(id: id),
            const SizedBox(height: 16),
            Text('Dernières factures', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _Expenses(id: id),
          ],
        ),
      ),
    );
  }
}

class _Products extends ConsumerWidget {
  const _Products({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncBody<List<SupplierProduct>>(
    value: ref.watch(supplierProductsProvider(id)),
    onRetry: () => ref.invalidate(supplierProductsProvider(id)),
    builder: (list) => list.isEmpty
        ? const Text('Aucun produit relié à ce fournisseur.', style: TextStyle(color: C.muted))
        : Panel(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                for (final p in list)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(p.name ?? 'Produit'),
                    subtitle: p.packaging == null ? null : Text(p.packaging!),
                    trailing: Text(
                      p.packagePrice != null ? Fmt.euro(p.packagePrice) : Fmt.euro(p.unitPrice),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ),
  );
}

class _Expenses extends ConsumerWidget {
  const _Expenses({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncBody<List<ExpenseRow>>(
    value: ref.watch(supplierExpensesProvider(id)),
    onRetry: () => ref.invalidate(supplierExpensesProvider(id)),
    builder: (list) => list.isEmpty
        ? const Text('Aucune facture pour l\'instant.', style: TextStyle(color: C.muted))
        : Column(
            children: [
              for (final e in list)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ExpenseRowTile(expense: e, onTap: () => context.push('/expenses/${e.id}')),
                ),
            ],
          ),
  );
}
