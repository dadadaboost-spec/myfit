import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';

import '../db/isar_provider.dart';
import '../db/isar_query_ext.dart';
import '../models/body_weight_log.dart';
import '../models/workout_session.dart';

class DataPoint {
  DataPoint(this.date, this.value);
  final DateTime date;
  final double value;
}

class ProgressService {
  ProgressService(this.isar);
  final Isar isar;

  /// 1RM по Epley: weight * (1 + reps/30). Берём лучший из подходов в сессии.
  Future<List<DataPoint>> oneRmHistory(String exerciseExternalId) async {
    final sessions = await isar.workoutSessions.where().sortByDate().findAllAny();
    final points = <DataPoint>[];
    for (final s in sessions) {
      double best = 0;
      for (final set in s.sets) {
        if (set.exerciseExternalId != exerciseExternalId) continue;
        final est = set.weight * (1 + set.reps / 30.0);
        if (est > best) best = est;
      }
      if (best > 0) points.add(DataPoint(s.date, best));
    }
    return points;
  }

  Future<List<DataPoint>> bodyWeightHistory() async {
    final logs = await isar.bodyWeightLogs.where().sortByDate().findAllAny();
    return logs.map((l) => DataPoint(l.date, l.kg)).toList();
  }

  Future<void> logBodyWeight(double kg, {DateTime? at}) async {
    final entry = BodyWeightLog()
      ..date = at ?? DateTime.now()
      ..kg = kg
      ..source = 'manual';
    await isar.writeTxn(() async {
      await isar.bodyWeightLogs.put(entry);
    });
  }

  /// Сумма поднятого тоннажа (weight × reps) по неделе для всех сессий.
  Future<List<DataPoint>> weeklyVolume({int weeks = 12}) async {
    final from = DateTime.now().subtract(Duration(days: weeks * 7));
    final sessions = await isar.workoutSessions
        .filter()
        .dateGreaterThan(from)
        .findAllAny();
    final byWeek = <DateTime, double>{};
    for (final s in sessions) {
      final mondayKey = _mondayOf(s.date);
      double vol = 0;
      for (final set in s.sets) {
        vol += set.weight * set.reps;
      }
      byWeek[mondayKey] = (byWeek[mondayKey] ?? 0) + vol;
    }
    final entries = byWeek.entries.toList()..sort((a, b) => a.key.compareTo(b.key));
    return entries.map((e) => DataPoint(e.key, e.value)).toList();
  }

  DateTime _mondayOf(DateTime d) {
    final day = DateTime(d.year, d.month, d.day);
    return day.subtract(Duration(days: day.weekday - 1));
  }
}

final progressServiceProvider = FutureProvider<ProgressService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return ProgressService(isar);
});

final oneRmProvider = FutureProvider.family<List<DataPoint>, String>((ref, id) async {
  final svc = await ref.watch(progressServiceProvider.future);
  return svc.oneRmHistory(id);
});

final bodyWeightProvider = FutureProvider<List<DataPoint>>((ref) async {
  final svc = await ref.watch(progressServiceProvider.future);
  return svc.bodyWeightHistory();
});

final weeklyVolumeProvider = FutureProvider<List<DataPoint>>((ref) async {
  final svc = await ref.watch(progressServiceProvider.future);
  return svc.weeklyVolume();
});
