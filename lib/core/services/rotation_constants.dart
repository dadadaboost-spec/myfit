import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Константы из nutrition.json, не попавшие в Isar (ротации, тайминги слотов).
class RotationConstants {
  RotationConstants({
    required this.mealSlots,
    required this.breakfastByDayMod4,
    required this.menuBlockByCycleDay,
    required this.snackRecipeId,
    required this.gainerRecipeId,
    required this.proteinPostWorkoutRecipeId,
    required this.waterTargetMl,
  });

  /// Все слоты приёмов пищи по порядку.
  final List<MealSlotDef> mealSlots;

  /// dayMod4 (0..3) → recipeExternalId завтрака.
  final Map<int, String> breakfastByDayMod4;

  /// cycleDay (1..12) → menuBlockExternalId.
  final Map<int, String> menuBlockByCycleDay;

  final String snackRecipeId;
  final String gainerRecipeId;
  final String proteinPostWorkoutRecipeId;
  final int waterTargetMl;
}

class MealSlotDef {
  MealSlotDef({
    required this.id,
    required this.name,
    required this.time,
    required this.targetKcal,
    required this.trainingDayOnly,
  });
  final String id;
  final String name;
  final String time;        // "HH:mm"
  final int targetKcal;
  final bool trainingDayOnly;
}

final rotationConstantsProvider = FutureProvider<RotationConstants>((ref) async {
  final raw = await rootBundle.loadString('assets/seed/nutrition.json');
  final json = jsonDecode(raw) as Map<String, dynamic>;

  final slots = (json['mealSlots'] as List).cast<Map<String, dynamic>>().map((s) {
    return MealSlotDef(
      id: s['id'] as String,
      name: s['name'] as String,
      time: s['time'] as String,
      targetKcal: (s['targetKcal'] as num).toInt(),
      trainingDayOnly: (s['trainingDayOnly'] as bool?) ?? false,
    );
  }).toList();

  final breakfast = <int, String>{};
  for (final b in (json['breakfastRotation'] as List).cast<Map<String, dynamic>>()) {
    breakfast[(b['dayMod4'] as num).toInt()] = b['recipeId'] as String;
  }

  // monthlyMenuRotation описан как { "days": "1–3", "blockId": "block_A" }.
  // Раскрываю в map cycleDay → blockId, считая 12-дневный цикл.
  final menuByDay = <int, String>{};
  for (final m in (json['monthlyMenuRotation'] as List).cast<Map<String, dynamic>>()) {
    final range = m['days'] as String;
    final blockId = m['blockId'] as String;
    // парсим "1–3" / "4-6" / "7–9" / "10–12" (с en-dash или дефисом)
    final parts = range.split(RegExp('[–-]'));
    final start = int.parse(parts[0].trim());
    final end = int.parse(parts[1].trim());
    for (int d = start; d <= end; d++) {
      menuByDay[d] = blockId;
    }
  }

  return RotationConstants(
    mealSlots: slots,
    breakfastByDayMod4: breakfast,
    menuBlockByCycleDay: menuByDay,
    snackRecipeId: 'snack_default',
    gainerRecipeId: 'gainer_serving',
    proteinPostWorkoutRecipeId: 'protein_post_workout',
    waterTargetMl: (json['dailyTargets']['water_ml'] as num).toInt(),
  );
});
