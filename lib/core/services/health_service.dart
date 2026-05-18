import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health/health.dart';
import 'package:isar_community/isar.dart';

import '../db/isar_provider.dart';
import '../models/body_weight_log.dart';

class HealthSummary {
  HealthSummary({this.steps, this.sleepMinutes, this.latestWeightKg});
  final int? steps;
  final int? sleepMinutes;
  final double? latestWeightKg;
}

class HealthService {
  HealthService(this.isar);
  final Isar isar;

  final Health _health = Health();
  bool _configured = false;

  static const _readTypes = [
    HealthDataType.WEIGHT,
    HealthDataType.STEPS,
    HealthDataType.SLEEP_ASLEEP,
  ];

  Future<void> _ensureConfigured() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  /// HealthKit/Health Connect доступен только на iOS/Android.
  bool get isSupported => !kIsWeb;

  Future<bool> requestPermissions() async {
    if (!isSupported) return false;
    await _ensureConfigured();
    return _health.requestAuthorization(
      _readTypes,
      permissions: List.filled(_readTypes.length, HealthDataAccess.READ),
    );
  }

  Future<HealthSummary> todaySummary() async {
    if (!isSupported) return HealthSummary();
    await _ensureConfigured();
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);

    final points = await _health.getHealthDataFromTypes(
      types: _readTypes,
      startTime: startOfDay.subtract(const Duration(days: 30)),
      endTime: now,
    );

    final stepsToday = points
        .where((p) => p.type == HealthDataType.STEPS && p.dateFrom.isAfter(startOfDay))
        .fold<num>(0, (sum, p) => sum + (_numericValue(p) ?? 0));

    final sleepToday = points
        .where((p) =>
            p.type == HealthDataType.SLEEP_ASLEEP &&
            p.dateTo.isAfter(startOfDay.subtract(const Duration(hours: 14))))
        .fold<num>(0, (sum, p) => sum + p.dateTo.difference(p.dateFrom).inMinutes);

    final weights = points.where((p) => p.type == HealthDataType.WEIGHT).toList()
      ..sort((a, b) => b.dateFrom.compareTo(a.dateFrom));
    final latestWeight = weights.isEmpty ? null : _numericValue(weights.first)?.toDouble();

    return HealthSummary(
      steps: stepsToday.toInt(),
      sleepMinutes: sleepToday.toInt(),
      latestWeightKg: latestWeight,
    );
  }

  /// Сохраняет вес из HealthKit как BodyWeightLog (если ещё нет такой записи за день).
  Future<void> syncBodyWeights({int days = 30}) async {
    if (!isSupported) return;
    await _ensureConfigured();
    final end = DateTime.now();
    final start = end.subtract(Duration(days: days));
    final pts = await _health.getHealthDataFromTypes(
      types: const [HealthDataType.WEIGHT],
      startTime: start,
      endTime: end,
    );
    await isar.writeTxn(() async {
      for (final p in pts) {
        final v = _numericValue(p);
        if (v == null) continue;
        final entry = BodyWeightLog()
          ..date = p.dateFrom
          ..kg = v.toDouble()
          ..source = 'healthkit';
        await isar.bodyWeightLogs.put(entry);
      }
    });
  }

  num? _numericValue(HealthDataPoint p) {
    final v = p.value;
    if (v is NumericHealthValue) return v.numericValue;
    return null;
  }
}

final healthServiceProvider = FutureProvider<HealthService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return HealthService(isar);
});

final healthSummaryProvider = FutureProvider<HealthSummary>((ref) async {
  final svc = await ref.watch(healthServiceProvider.future);
  try {
    return await svc.todaySummary();
  } catch (_) {
    return HealthSummary();
  }
});
