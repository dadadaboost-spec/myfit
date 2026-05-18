import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';

import '../db/isar_provider.dart';
import '../db/isar_query_ext.dart';
import '../models/supplement.dart';
import '../models/supplement_log.dart';
import 'nutrition_service.dart' show NutritionService;

class ScheduledDose {
  ScheduledDose({
    required this.supplement,
    required this.time,
    required this.note,
    required this.taken,
    this.logId,
  });
  final Supplement supplement;
  final String time;         // "HH:mm"
  final String? note;
  final bool taken;
  final int? logId;
}

class SupplementService {
  SupplementService(this.isar);
  final Isar isar;

  /// Все приёмы спортпита на сегодня (учитывает trainingDayOnly).
  Future<List<ScheduledDose>> scheduleForDate(DateTime date) async {
    final isTraining = NutritionService.isTrainingDay(date);
    final allSupps = await isar.supplements.where().findAllAny();
    final from = DateTime(date.year, date.month, date.day);
    final to = from.add(const Duration(days: 1)).subtract(const Duration(milliseconds: 1));
    final logs = await isar.supplementLogs
        .filter()
        .dateBetween(from, to)
        .findAllAny();
    final logBy = <String, SupplementLog>{
      for (final l in logs) '${l.supplementExternalId}@${l.timeSlot}': l,
    };

    final result = <ScheduledDose>[];
    for (final s in allSupps) {
      for (final t in s.timings) {
        if (t.trainingDayOnly && !isTraining) continue;
        final key = '${s.externalId}@${t.time}';
        final log = logBy[key];
        result.add(ScheduledDose(
          supplement: s,
          time: t.time,
          note: t.note,
          taken: log?.taken ?? false,
          logId: log?.id,
        ));
      }
    }
    result.sort((a, b) => a.time.compareTo(b.time));
    return result;
  }

  Future<void> toggleTaken(ScheduledDose dose, DateTime date) async {
    await isar.writeTxn(() async {
      if (dose.logId != null) {
        await isar.supplementLogs.delete(dose.logId!);
        return;
      }
      final log = SupplementLog()
        ..date = DateTime(date.year, date.month, date.day)
        ..supplementExternalId = dose.supplement.externalId
        ..timeSlot = dose.time
        ..taken = true;
      await isar.supplementLogs.put(log);
    });
  }
}

final supplementServiceProvider = FutureProvider<SupplementService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return SupplementService(isar);
});

final todaySupplementsProvider =
    FutureProvider.family<List<ScheduledDose>, DateTime>((ref, date) async {
  final svc = await ref.watch(supplementServiceProvider.future);
  return svc.scheduleForDate(date);
});
