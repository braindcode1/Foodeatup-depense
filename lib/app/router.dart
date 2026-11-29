import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/models.dart';
import '../features/accountant/accountant_screen.dart';
import '../features/auth/choose_establishment_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/expenses/expense_detail_screen.dart';
import '../features/expenses/expenses_screen.dart';
import '../features/review/review_screen.dart';
import '../features/scanner/scanner_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/suppliers/supplier_detail_screen.dart';
import '../features/suppliers/suppliers_screen.dart';
import 'session.dart';
import 'shell.dart';

/// Écran attendu selon l'état de la session (null = l'adresse demandée convient).
String? redirectFor(AsyncValue<Session> session, String location) {
  if (session.isLoading && !session.hasValue) return location == '/loading' ? null : '/loading';
  final step = session.value?.step ?? SessionStep.signedOut;
  return switch (step) {
    SessionStep.signedOut => location == '/login' ? null : '/login',
    SessionStep.choosing => location == '/choose' ? null : '/choose',
    SessionStep.ready => const {'/login', '/choose', '/loading'}.contains(location) ? '/' : null,
  };
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);
  return GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) => redirectFor(ref.read(sessionProvider), state.matchedLocation),
    routes: [
      GoRoute(
        path: '/loading',
        builder: (_, _) => const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/choose', builder: (_, _) => const ChooseEstablishmentScreen()),
      ShellRoute(
        builder: (_, state, child) => AppShell(location: state.matchedLocation, child: child),
        routes: [
          GoRoute(
            path: '/',
            pageBuilder: (_, _) => const NoTransitionPage(child: DashboardScreen()),
          ),
          GoRoute(
            path: '/expenses',
            pageBuilder: (_, s) => NoTransitionPage(
              key: ValueKey(s.uri.toString()),
              child: ExpensesScreen(
                initialStatus: s.uri.queryParameters['status'] == null ? null : ExpenseStatus.parse(s.uri.queryParameters['status']),
                missingOnly: s.uri.queryParameters['receipt'] == '0',
              ),
            ),
          ),
          GoRoute(
            path: '/suppliers',
            pageBuilder: (_, _) => const NoTransitionPage(child: SuppliersScreen()),
          ),
          GoRoute(
            path: '/accountant',
            pageBuilder: (_, _) => const NoTransitionPage(child: AccountantScreen()),
          ),
        ],
      ),
      GoRoute(
        path: '/expenses/:id',
        builder: (_, s) => ExpenseDetailScreen(id: int.parse(s.pathParameters['id']!)),
      ),
      GoRoute(
        path: '/suppliers/:id',
        builder: (_, s) => SupplierDetailScreen(id: int.parse(s.pathParameters['id']!)),
      ),
      GoRoute(path: '/scan', builder: (_, _) => const ScannerScreen()),
      GoRoute(
        path: '/review',
        redirect: (_, s) => s.extra is ScanPreview ? null : '/scan',
        builder: (_, s) => ReviewScreen(preview: s.extra! as ScanPreview),
      ),
      GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
    ],
  );
});
