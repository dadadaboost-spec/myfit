import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';

import '../db/isar_provider.dart';
import '../db/isar_query_ext.dart';
import '../models/water_log.dart';

class WaterService {
  WaterService(this.isar);
  final Isar isar;

  Future<int> totalForDate(DateTime date) async {
    final from = DateTime(date.year, date.month, date.day);
    final to = from.add(const Duration(days: 1)).subtract(const Duration(milliseconds: 1));
    final entries = await isar.waterLogs.filter().dateBetween(from, to).findAllAny();
    return entries.fold<int>(0, (sum, e) => sum + e.ml);
  }

  Future<void> add(int ml, DateTime date) async {
    final entry = WaterLog()
      ..date = DateTime(date.year, date.month, date.day, DateTime.now().hour, DateTime.now().minute)
      ..ml = ml;
    await isar.writeTxn(() async {
      await isar.waterLogs.put(entry);
    });
  }

  Future<void> undoLast(DateTime date) async {
    final from = DateTime(date.year, date.month, date.day);
    final to = from.add(const Duration(days: 1)).subtract(const Duration(milliseconds: 1));
    final entries = await isar.waterLogs.filter().dateBetween(from, to).sortByDateDesc().findAllAny();
    if (entries.isEmpty) return;
    await isar.writeTxn(() async {
      await isar.waterLogs.delete(entries.first.id);
    });
  }
}

final waterServiceProvider = FutureProvider<WaterService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return WaterService(isar);
});

final waterTotalProvider = FutureProvider.family<int, DateTime>((ref, date) async {
  final svc = await ref.watch(waterServiceProvider.future);
  return svc.totalForDate(date);
});
