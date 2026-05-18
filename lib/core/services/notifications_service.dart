import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../db/isar_provider.dart';
import '../db/isar_query_ext.dart';
import '../models/supplement.dart';
import 'nutrition_service.dart' show NutritionService;

class NotificationsService {
  NotificationsService(this.isar);
  final Isar isar;

  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  bool get isSupported => !kIsWeb;

  Future<void> init() async {
    if (_initialized || !isSupported) return;
    tzdata.initializeTimeZones();
    const settings = InitializationSettings(
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    await _plugin.initialize(settings);
    _initialized = true;
  }

  Future<bool> requestPermission() async {
    if (!isSupported) return false;
    final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    final granted = await ios?.requestPermissions(alert: true, badge: true, sound: true);
    return granted ?? false;
  }

  /// Перепланирует уведомления для всех приёмов спортпита (учитывает trainingDayOnly).
  Future<void> rescheduleAll() async {
    if (!isSupported) return;
    await _plugin.cancelAll();
    final supps = await isar.supplements.where().findAllAny();
    for (final s in supps) {
      for (final t in s.timings) {
        await _scheduleDaily(s, t.time, t.note ?? '');
      }
    }
  }

  Future<void> _scheduleDaily(Supplement s, String hhmm, String note) async {
    final parts = hhmm.split(':');
    if (parts.length != 2) return;
    final hour = int.tryParse(parts[0]);
    final min = int.tryParse(parts[1]);
    if (hour == null || min == null) return;

    final now = tz.TZDateTime.now(tz.local);
    var firstFire = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, min);
    if (firstFire.isBefore(now)) firstFire = firstFire.add(const Duration(days: 1));

    // ID = детерминированный hash(supp.externalId + hhmm), укладываем в int32.
    final id = ('${s.externalId}@$hhmm').hashCode & 0x7FFFFFFF;

    const details = NotificationDetails(
      iOS: DarwinNotificationDetails(presentSound: true, presentAlert: true),
    );

    try {
      await _plugin.zonedSchedule(
        id,
        s.name,
        '${s.dose}${note.isNotEmpty ? " · $note" : ""}',
        firstFire,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
        payload: 'supplement:${s.externalId}',
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to schedule ${s.externalId}@$hhmm: $e');
      }
    }
  }

  /// Полезно для UI: пропускать ли trainingDayOnly в день отдыха.
  bool shouldFireOnDate(Supplement s, String hhmm, DateTime date) {
    final isTraining = NutritionService.isTrainingDay(date);
    final timing = s.timings.firstWhere((t) => t.time == hhmm, orElse: () => s.timings.first);
    return !timing.trainingDayOnly || isTraining;
  }
}

final notificationsServiceProvider = FutureProvider<NotificationsService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  final svc = NotificationsService(isar);
  await svc.init();
  return svc;
});
