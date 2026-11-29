import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/session.dart';
import '../data/models.dart';
import 'common.dart';

/// Toute écriture suit la même règle que le serveur : aperçu (sans `confirm`), accord de la
/// personne, puis exécution (`confirm: true`). Rend vrai si l'écriture a été faite.
Future<bool> runWrite(
  BuildContext context,
  WidgetRef ref, {
  required Future<WriteResult> Function(bool confirm) call,
  required String title,
  required String confirmLabel,
  List<Widget> Function(WriteResult preview)? details,
  bool danger = false,
}) async {
  try {
    final preview = await call(false);
    if (!context.mounted) return false;
    if (!preview.applied) {
      final ok = await confirmSheet(
        context,
        title: title,
        message: preview.message.isEmpty ? 'Vérifiez avant de valider.' : preview.message,
        confirmLabel: confirmLabel,
        details: details?.call(preview) ?? const [],
        danger: danger,
      );
      if (!ok || !context.mounted) return false;
      final done = await call(true);
      if (!context.mounted) return false;
      toast(context, done.message.isEmpty ? 'C\'est fait.' : done.message);
    } else {
      toast(context, preview.message.isEmpty ? 'C\'est fait.' : preview.message);
    }
    ref.read(dataVersionProvider.notifier).bump();
    return true;
  } catch (e) {
    await ref.read(sessionProvider.notifier).onError(e);
    if (context.mounted) toast(context, messageOf(e), error: true);
    return false;
  }
}
