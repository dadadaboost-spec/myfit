import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';

import '../db/isar_provider.dart';
import '../db/isar_query_ext.dart';
import '../models/app_state.dart';
import '../models/exercise.dart';
import '../models/workout_day.dart';
import '../models/workout_session.dart';

class WorkoutService {
  WorkoutService(this.isar);
  final Isar isar;

  static DateTime dayKey(DateTime d) => DateTime(d.year, d.month, d.day);
  static DateTime _dayKey(DateTime d) => dayKey(d);

  /// Версия А/Б по неделе программы.
  /// Неделя 1, 3, 5... → A; неделя 2, 4, 6... → B (как в v9).
  String versionForDate(DateTime date, DateTime programStart) {
    final start = _dayKey(programStart);
    final today = _dayKey(date);
    // Сдвигаемся к понедельнику недели старта
    final mondayOfStart = start.subtract(Duration(days: start.weekday - 1));
    final weeksSince = today.difference(mondayOfStart).inDays ~/ 7;
    return weeksSince.isEven ? 'A' : 'B';
  }

  Future<WorkoutSession> openOrCreateSession({
    required DateTime date,
    required int dayNum,
    required String version,
  }) async {
    final key = _dayKey(date);
    final from = key;
    final to = key.add(const Duration(days: 1)).subtract(const Duration(milliseconds: 1));
    final existing = await isar.workoutSessions
        .filter()
        .dateBetween(from, to)
        .and()
        .dayNumEqualTo(dayNum)
        .findFirstAny();
    if (existing != null) return existing;
    final session = WorkoutSession()
      ..date = key
      ..dayNum = dayNum
      ..version = version;
    await isar.writeTxn(() async {
      await isar.workoutSessions.put(session);
    });
    return session;
  }

  Future<void> logSet({
    required WorkoutSession session,
    required String exerciseExternalId,
    required int setNumber,
    required double weight,
    required int reps,
    int? rpe,
    int? restActualSec,
  }) async {
    final updated = WorkoutSession()
      ..id = session.id
      ..date = session.date
      ..dayNum = session.dayNum
      ..version = session.version
      ..note = session.note
      ..sets = [
        ...session.sets,
        WorkoutSetLog()
          ..exerciseExternalId = exerciseExternalId
          ..setNumber = setNumber
          ..weight = weight
          ..reps = reps
          ..rpe = rpe
          ..restActualSec = restActualSec,
      ];
    await isar.writeTxn(() async {
      await isar.workoutSessions.put(updated);
    });
  }

  /// Веса/повторы прошлого подхода этого упражнения (для подсказки «как в прошлый раз»).
  Future<WorkoutSetLog?> lastSetFor(String exerciseExternalId) async {
    final sessions = await isar.workoutSessions
        .where()
        .sortByDateDesc()
        .findAllAny();
    for (final s in sessions) {
      final relevant = s.sets.where((set) => set.exerciseExternalId == exerciseExternalId).toList();
      if (relevant.isEmpty) continue;
      relevant.sort((a, b) => b.setNumber.compareTo(a.setNumber));
      return relevant.first;
    }
    return null;
  }

  Future<Exercise?> exerciseById(String externalId) =>
      isar.exercises.filter().externalIdEqualTo(externalId).findFirstAny();
}

final workoutServiceProvider = FutureProvider<WorkoutService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return WorkoutService(isar);
});

class WorkoutContext {
  WorkoutContext({required this.day, required this.version, required this.session});
  final WorkoutDay day;
  final String version;
  final WorkoutSession session;
}

final workoutContextProvider = FutureProvider.family<WorkoutContext, int>((ref, dayNum) async {
  final isar = await ref.watch(isarProvider.future);
  final svc = await ref.watch(workoutServiceProvider.future);
  final day = await isar.workoutDays.filter().dayNumEqualTo(dayNum).findFirstAny();
  if (day == null) throw Exception('Workout day $dayNum not found');
  final state = await isar.appStates.get(0) ?? AppState();
  final start = state.programStartDate ?? WorkoutService.dayKey(DateTime.now());
  final version = svc.versionForDate(DateTime.now(), start);
  final session = await svc.openOrCreateSession(date: DateTime.now(), dayNum: dayNum, version: version);
  return WorkoutContext(day: day, version: version, session: session);
});
