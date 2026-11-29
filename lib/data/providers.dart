import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/session.dart';
import '../core/format.dart';
import 'expenses_api.dart';
import 'models.dart';

/// Lecture depuis le serveur, relue après chaque écriture (`dataVersionProvider`).
/// Une erreur 401 renvoie à la connexion.
Future<T> _read<T>(Ref ref, Future<T> Function(ExpensesApi api) f) async {
  ref.watch(dataVersionProvider);
  final api = ref.watch(apiProvider);
  try {
    return await f(api);
  } catch (e) {
    await ref.read(sessionProvider.notifier).onError(e);
    rethrow;
  }
}

/// Mois affiché (tableau de bord et comptable), « AAAA-MM ».
class SelectedMonth extends Notifier<String> {
  @override
  String build() => Fmt.moisCourant();

  void set(String ym) => state = ym;
}

final monthProvider = NotifierProvider<SelectedMonth, String>(SelectedMonth.new);

final statsProvider = FutureProvider.autoDispose.family<ExpenseStats, String>((ref, month) => _read(ref, (a) => a.stats(month: month)));

final latestExpensesProvider = FutureProvider.autoDispose<List<ExpenseRow>>(
  (ref) => _read(ref, (a) async => (await a.listExpenses(const ExpenseFilter(), limit: 3)).items),
);

final expenseProvider = FutureProvider.autoDispose.family<ExpenseDetail, int>((ref, id) => _read(ref, (a) => a.getExpense(id)));

final suppliersProvider = FutureProvider.autoDispose<List<Supplier>>((ref) => _read(ref, (a) => a.listSuppliers()));

final supplierProvider = FutureProvider.autoDispose.family<Supplier, int>((ref, id) => _read(ref, (a) => a.getSupplier(id)));

final supplierProductsProvider = FutureProvider.autoDispose.family<List<SupplierProduct>, int>((ref, id) => _read(ref, (a) => a.supplierProducts(id)));

final supplierExpensesProvider = FutureProvider.autoDispose.family<List<ExpenseRow>, int>(
  (ref, id) => _read(ref, (a) async => (await a.listExpenses(ExpenseFilter(supplierId: id), limit: 20)).items),
);

final categoriesProvider = FutureProvider<List<CategoryGroup>>((ref) => _read(ref, (a) => a.categories()));

/// Libellé et compte d'une catégorie ; null si inconnue (à reclasser).
final categoryIndexProvider = Provider<Map<String, Category>>((ref) {
  final groups = ref.watch(categoriesProvider).value ?? const [];
  return {
    for (final g in groups)
      for (final c in g.categories) c.key: c,
  };
});

final accountantCheckProvider = FutureProvider.autoDispose.family<AccountantCheck, String>((ref, month) => _read(ref, (a) => a.checkForAccountant(month)));
