import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/mcp_client.dart';
import '../core/mcp_error.dart';
import '../core/oauth.dart';
import '../core/secure_store.dart';
import '../data/expenses_api.dart';
import '../data/expenses_api_demo.dart';
import '../data/expenses_api_mcp.dart';
import '../data/models.dart';

enum SessionStep { signedOut, choosing, ready }

class Session {
  const Session({required this.step, this.api, this.establishment, this.choices = const []});

  final SessionStep step;
  final ExpensesApi? api;
  final Establishment? establishment;
  final List<Establishment> choices;

  bool get demo => api?.isDemo ?? false;

  static const signedOut = Session(step: SessionStep.signedOut);
}

final storeProvider = Provider<KeyValueStore>((ref) => SecureStore());

final oauthProvider = Provider<OAuthService>((ref) => OAuthService(store: ref.watch(storeProvider)));

/// Fabrique du vrai serveur (remplacée dans les tests).
final mcpApiFactoryProvider = Provider<ExpensesApiMcp Function()>(
  (ref) =>
      () => ExpensesApiMcp(McpClient(tokens: ref.read(oauthProvider))),
);

class SessionController extends AsyncNotifier<Session> {
  KeyValueStore get _store => ref.read(storeProvider);

  @override
  Future<Session> build() async {
    if (await _store.read(StoreKeys.demo) == '1') return _demo();
    if (!await ref.read(oauthProvider).signedIn) return Session.signedOut;
    final id = int.tryParse(await _store.read(StoreKeys.establishmentId) ?? '');
    final name = await _store.read(StoreKeys.establishmentName);
    if (id != null && name != null) {
      final api = ref.read(mcpApiFactoryProvider)()..establishmentId = id;
      return Session(
        step: SessionStep.ready,
        api: api,
        establishment: Establishment(id: id, name: name),
      );
    }
    return _afterSignIn();
  }

  Session _demo() {
    final api = ExpensesApiDemo();
    return Session(
      step: SessionStep.ready,
      api: api,
      establishment: const Establishment(id: 0, name: 'Le Bistrot du Marché (démo)'),
    );
  }

  /// Après la connexion : un seul restaurant = choisi tout seul ; plusieurs = la liste.
  Future<Session> _afterSignIn() async {
    final api = ref.read(mcpApiFactoryProvider)();
    final list = await api.listEstablishments();
    if (list.isEmpty) {
      throw McpException('Aucun restaurant n\'est rattaché à ce compte FoodEatUp.', status: 403);
    }
    if (list.length == 1) return _ready(api, list.first);
    return Session(step: SessionStep.choosing, api: api, choices: list);
  }

  Future<Session> _ready(ExpensesApiMcp api, Establishment e) async {
    api.establishmentId = e.id;
    await _store.write(StoreKeys.establishmentId, '${e.id}');
    await _store.write(StoreKeys.establishmentName, e.name);
    return Session(step: SessionStep.ready, api: api, establishment: e);
  }

  Future<void> signIn() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(oauthProvider).signIn();
      return _afterSignIn();
    });
  }

  Future<void> startDemo() async {
    await _store.write(StoreKeys.demo, '1');
    state = AsyncData(_demo());
  }

  Future<void> choose(Establishment e) async {
    final api = ref.read(mcpApiFactoryProvider)();
    state = AsyncData(await _ready(api, e));
  }

  /// Réglages › Changer de restaurant.
  Future<void> changeEstablishment() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final api = ref.read(mcpApiFactoryProvider)();
      final list = await api.listEstablishments();
      return Session(step: SessionStep.choosing, api: api, choices: list);
    });
  }

  Future<void> signOut() async {
    await _store.write(StoreKeys.demo, null);
    await ref.read(oauthProvider).signOut();
    state = const AsyncData(Session.signedOut);
  }

  /// Une erreur 401 n'importe où : la session est perdue, retour à la connexion.
  Future<void> onError(Object e) async {
    if (e is McpException && e.unauthorized && !(state.value?.demo ?? false)) await signOut();
  }
}

final sessionProvider = AsyncNotifierProvider<SessionController, Session>(SessionController.new);

/// Le restaurant ouvert et son accès aux données. Seulement quand la session est prête.
final apiProvider = Provider<ExpensesApi>((ref) {
  final s = ref.watch(sessionProvider).value;
  final api = s?.api;
  if (s?.step != SessionStep.ready || api == null) throw StateError('Session non prête');
  return api;
});

/// Augmenté après chaque écriture : les écrans relisent le serveur.
class DataVersion extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

final dataVersionProvider = NotifierProvider<DataVersion, int>(DataVersion.new);
