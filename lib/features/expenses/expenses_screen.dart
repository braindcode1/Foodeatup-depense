import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/session.dart';
import '../../data/expenses_api.dart';
import '../../data/models.dart';
import '../../widgets/common.dart';
import 'expense_row_tile.dart';

/// 05 — Dépenses : `list_expenses` avec statut, recherche, facture manquante, page par page.
class ExpensesScreen extends ConsumerStatefulWidget {
  const ExpensesScreen({super.key, this.initialStatus, this.missingOnly = false});

  final ExpenseStatus? initialStatus;
  final bool missingOnly;

  @override
  ConsumerState<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends ConsumerState<ExpensesScreen> {
  late ExpenseFilter _filter = ExpenseFilter(status: widget.initialStatus, hasReceipt: widget.missingOnly ? false : null);
  final _items = <ExpenseRow>[];
  String? _cursor;
  bool _loading = false;
  bool _end = false;
  Object? _error;
  Timer? _debounce;
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 300) _more();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _reload());
  }

  @override
  void didUpdateWidget(ExpensesScreen old) {
    super.didUpdateWidget(old);
    if (old.initialStatus != widget.initialStatus || old.missingOnly != widget.missingOnly) {
      _filter = ExpenseFilter(status: widget.initialStatus, hasReceipt: widget.missingOnly ? false : null);
      _reload();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    setState(() {
      _items.clear();
      _cursor = null;
      _end = false;
      _error = null;
    });
    await _more();
  }

  Future<void> _more() async {
    if (_loading || _end) return;
    setState(() => _loading = true);
    try {
      final page = await ref.read(apiProvider).listExpenses(_filter, cursor: _cursor);
      if (!mounted) return;
      setState(() {
        _items.addAll(page.items);
        _cursor = page.nextCursor;
        _end = page.nextCursor == null;
      });
    } catch (e) {
      await ref.read(sessionProvider.notifier).onError(e);
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _setFilter(ExpenseFilter f) {
    _filter = f;
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(dataVersionProvider, (_, _) => _reload());
    final demo = ref.watch(sessionProvider).value?.demo ?? false;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dépenses'),
        actions: [if (demo) const Padding(padding: EdgeInsets.only(right: 12), child: DemoBadge())],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
            child: TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Fournisseur, n° de facture…', isDense: true),
              textInputAction: TextInputAction.search,
              onChanged: (v) {
                _debounce?.cancel();
                _debounce = Timer(const Duration(milliseconds: 400), () => _setFilter(_filter.copyWith(search: v)));
              },
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _chip(
                  'Toutes',
                  _filter.status == null && _filter.hasReceipt == null,
                  () => _setFilter(_filter.copyWith(clearStatus: true, clearReceipt: true)),
                ),
                _chip('À payer', _filter.status == ExpenseStatus.enAttente, () => _setFilter(_filter.copyWith(status: ExpenseStatus.enAttente))),
                _chip('Payées', _filter.status == ExpenseStatus.payee, () => _setFilter(_filter.copyWith(status: ExpenseStatus.payee))),
                _chip(
                  'Facture manquante',
                  _filter.hasReceipt == false,
                  () => _setFilter(_filter.hasReceipt == false ? _filter.copyWith(clearReceipt: true) : _filter.copyWith(hasReceipt: false)),
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _reload,
              child: ListView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                children: [
                  if (_error != null && _items.isEmpty)
                    ErrorState(error: _error!, onRetry: _reload)
                  else if (!_loading && _items.isEmpty)
                    EmptyState(
                      icon: Icons.inbox_rounded,
                      title: 'Aucune dépense',
                      text: 'Aucune dépense ne correspond à ces filtres.',
                      action: FilledButton.icon(
                        onPressed: () => context.push('/scan'),
                        icon: const Icon(Icons.photo_camera_outlined),
                        label: const Text('Scanner une facture'),
                      ),
                    ),
                  for (final e in _items) ...[ExpenseRowTile(expense: e, onTap: () => context.push('/expenses/${e.id}')), const SizedBox(height: 10)],
                  if (_loading)
                    const Center(
                      child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator()),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: ChoiceChip(label: Text(label), selected: selected, onSelected: (_) => onTap()),
  );
}
