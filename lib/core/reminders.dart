import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../data/models.dart';
import 'format.dart';

/// Rappel la veille d'une échéance, à 9 h (heure de Paris), programmé SUR le téléphone :
/// aucun serveur de notifications, il marche même sans réseau. Reprogrammé à chaque lecture des
/// factures à payer : une facture payée ou modifiée n'envoie plus son ancien rappel.
abstract class ReminderScheduler {
  /// Reprogramme les rappels ; rend le nombre de rappels posés.
  Future<int> sync(List<ExpenseRow> unpaid);

  Future<void> cancelAll();

  /// Demande l'autorisation d'afficher des notifications (Android 13+, iOS). Vrai si accordée.
  Future<bool> askPermission();
}

/// Les heures de rappel calculées hors plugin (testées).
class ReminderPlanner {
  const ReminderPlanner({this.hour = 9, this.max = 50});

  final int hour;
  final int max;

  /// (expense, instant du rappel) pour les factures dont la veille de l'échéance est à venir.
  List<(ExpenseRow, DateTime)> plan(List<ExpenseRow> unpaid, DateTime now) {
    final out = <(ExpenseRow, DateTime)>[];
    for (final e in unpaid) {
      final due = Fmt.parseDate(e.dueDate);
      if (due == null) continue;
      final at = DateTime(due.year, due.month, due.day - 1, hour);
      if (at.isAfter(now)) out.add((e, at));
    }
    out.sort((a, b) => a.$2.compareTo(b.$2));
    return out.take(max).toList();
  }
}

class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler([FlutterLocalNotificationsPlugin? plugin]) : _p = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _p;
  Future<void>? _ready;

  Future<void> _init() => _ready ??= () async {
    tzdata.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Europe/Paris'));
    await _p.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(requestAlertPermission: false, requestBadgePermission: false, requestSoundPermission: false),
      ),
    );
  }();

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'echeances',
      'Échéances des factures',
      channelDescription: 'Rappel la veille d\'une facture à payer',
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(),
  );

  @override
  Future<int> sync(List<ExpenseRow> unpaid) async {
    try {
      await _init();
      await _p.cancelAll();
      final plan = const ReminderPlanner().plan(unpaid, DateTime.now());
      for (final (e, at) in plan) {
        await _p.zonedSchedule(
          id: e.id,
          scheduledDate: tz.TZDateTime(tz.local, at.year, at.month, at.day, at.hour),
          notificationDetails: _details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          title: 'Facture à payer demain',
          body: '${e.supplierName ?? e.number} · ${Fmt.euro(e.total)} — échéance le ${Fmt.date(e.dueDate)}',
          payload: '/expenses/${e.id}',
        );
      }
      return plan.length;
    } catch (err) {
      // Un rappel qui ne se programme pas ne doit jamais casser l'écran.
      debugPrint('Rappels non programmés : $err');
      return 0;
    }
  }

  @override
  Future<void> cancelAll() async {
    try {
      await _init();
      await _p.cancelAll();
    } catch (_) {}
  }

  @override
  Future<bool> askPermission() async {
    try {
      await _init();
      final android = _p.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) return await android.requestNotificationsPermission() ?? false;
      final ios = _p.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) return await ios.requestPermissions(alert: true, badge: true, sound: true) ?? false;
      return false;
    } catch (_) {
      return false;
    }
  }
}

/// Pour les tests et le mode démo : rien n'est programmé.
class NoReminderScheduler implements ReminderScheduler {
  @override
  Future<int> sync(List<ExpenseRow> unpaid) async => 0;
  @override
  Future<void> cancelAll() async {}
  @override
  Future<bool> askPermission() async => false;
}
