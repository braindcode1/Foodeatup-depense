import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models.dart';

/// Une pile de factures lues d'un coup, vérifiées une par une.
/// Rien n'est enregistré ici : chaque facture passe par l'écran Vérifier.
class LotFactures {
  const LotFactures({required this.previews, this.index = 0, this.enregistrees = 0, this.passees = 0, this.echecs = 0});

  final List<ScanPreview> previews;
  final int index;
  final int enregistrees;
  final int passees;

  /// Factures que le serveur n'a pas pu lire (à reprendre une par une).
  final int echecs;

  int get total => previews.length;
  bool get fini => index >= previews.length;
  ScanPreview? get courante => fini ? null : previews[index];

  LotFactures suivante({required bool enregistree}) => LotFactures(
    previews: previews,
    index: index + 1,
    enregistrees: enregistrees + (enregistree ? 1 : 0),
    passees: passees + (enregistree ? 0 : 1),
    echecs: echecs,
  );
}

class LotFacturesNotifier extends Notifier<LotFactures?> {
  @override
  LotFactures? build() => null;

  void commencer(List<ScanPreview> previews, {int echecs = 0}) => state = previews.isEmpty ? null : LotFactures(previews: previews, echecs: echecs);

  /// Passe à la facture suivante et la rend (null à la fin du lot).
  ScanPreview? avancer({required bool enregistree}) {
    final s = state;
    if (s == null) return null;
    state = s.suivante(enregistree: enregistree);
    return state!.courante;
  }

  void vider() => state = null;
}

final lotFacturesProvider = NotifierProvider<LotFacturesNotifier, LotFactures?>(LotFacturesNotifier.new);
