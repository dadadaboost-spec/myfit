import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';

import '../db/isar_provider.dart';
import '../db/isar_query_ext.dart';
import '../models/app_state.dart';
import '../models/meal_log.dart';
import '../models/menu_block.dart';
import '../models/product.dart';
import '../models/recipe.dart';
import 'cooking_service.dart';
import 'rotation_constants.dart';

class MacroSnapshot {
  const MacroSnapshot({this.kcal = 0, this.protein = 0, this.fat = 0, this.carbs = 0});
  final double kcal;
  final double protein;
  final double fat;
  final double carbs;

  MacroSnapshot operator +(MacroSnapshot other) => MacroSnapshot(
        kcal: kcal + other.kcal,
        protein: protein + other.protein,
        fat: fat + other.fat,
        carbs: carbs + other.carbs,
      );

  MacroSnapshot scale(double factor) => MacroSnapshot(
        kcal: kcal * factor, protein: protein * factor, fat: fat * factor, carbs: carbs * factor,
      );
}

enum MealStatus { planned, eaten, skipped }

class PlannedMeal {
  PlannedMeal({
    required this.slotId,
    required this.slotName,
    required this.time,
    required this.recipe,
    required this.macros,
    required this.status,
    this.loggedMacros,
    this.logEntryIsarId,
  });
  final String slotId;
  final String slotName;
  final String time;
  final Recipe? recipe;
  final MacroSnapshot macros;          // плановые
  final MealStatus status;
  final MacroSnapshot? loggedMacros;   // фактические (если съел)
  final int? logEntryIsarId;
}

class DayPlan {
  DayPlan({
    required this.date,
    required this.meals,
    required this.target,
    required this.consumed,
  });
  final DateTime date;
  final List<PlannedMeal> meals;
  final MacroSnapshot target;
  final MacroSnapshot consumed;
}

class NutritionService {
  NutritionService(this.isar, this.constants, this.cooking);
  final Isar isar;
  final RotationConstants constants;
  final CookingService cooking;

  static bool isTrainingDay(DateTime date) {
    switch (date.weekday) {
      case DateTime.monday:
      case DateTime.tuesday:
      case DateTime.thursday:
      case DateTime.friday:
        return true;
      default:
        return false;
    }
  }

  static DateTime _dayKey(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Сколько дней прошло с начала программы (0-based).
  int dayIndexFor(DateTime date, DateTime programStart) {
    final a = _dayKey(date);
    final b = _dayKey(programStart);
    return a.difference(b).inDays;
  }

  Future<MacroSnapshot> computeRecipeMacros(Recipe r) async {
    var snap = const MacroSnapshot();
    for (final ing in r.ingredients) {
      final prod = await isar.products
          .filter()
          .externalIdEqualTo(ing.productExternalId)
          .findFirstAny();
      if (prod == null) continue;
      final mult = ing.grams / 100.0;
      snap = snap + MacroSnapshot(
        kcal: prod.kcal100 * mult,
        protein: prod.p100 * mult,
        fat: prod.f100 * mult,
        carbs: prod.c100 * mult,
      );
    }
    return snap;
  }

  Future<Recipe?> _recipeById(String externalId) =>
      isar.recipes.filter().externalIdEqualTo(externalId).findFirstAny();

  /// Возвращает recipeId, запланированный для конкретного слота на дату.
  Future<String?> _plannedRecipeIdFor(String slotId, DateTime date, DateTime programStart) async {
    final di = dayIndexFor(date, programStart);
    switch (slotId) {
      case 'breakfast':
        return constants.breakfastByDayMod4[di % 4];
      case 'snack':
        return constants.snackRecipeId;
      case 'gainer_1':
      case 'gainer_2':
        return constants.gainerRecipeId;
      case 'lunch':
        {
          final cycleDay = (di % 12) + 1;
          final blockId = constants.menuBlockByCycleDay[cycleDay];
          if (blockId == null) return null;
          final block = await isar.menuBlocks.filter().externalIdEqualTo(blockId).findFirstAny();
          return block?.lunchRecipeExternalId;
        }
      case 'dinner':
        {
          // На тренировочный ужин в исходном плане идёт «протеин/ужин».
          // Берём всегда обычный ужин из блока (протеин — отдельный спортпит-слот).
          final cycleDay = (di % 12) + 1;
          final blockId = constants.menuBlockByCycleDay[cycleDay];
          if (blockId == null) return null;
          final block = await isar.menuBlocks.filter().externalIdEqualTo(blockId).findFirstAny();
          return block?.dinnerRecipeExternalId;
        }
    }
    return null;
  }

  Future<DayPlan> buildDayPlan(DateTime date, AppState state) async {
    final programStart = state.programStartDate ?? _dayKey(date);
    final training = isTrainingDay(date);

    // Загружаем все логи за день, индексируем по slotId
    final from = _dayKey(date);
    final to = from.add(const Duration(days: 1));
    final logs = await isar.mealLogEntrys
        .filter()
        .dateBetween(from, to.subtract(const Duration(milliseconds: 1)))
        .findAllAny();
    final bySlot = <String, MealLogEntry>{ for (final l in logs) l.slotId: l };

    final meals = <PlannedMeal>[];
    for (final slot in constants.mealSlots) {
      if (slot.trainingDayOnly && !training) continue;
      final recipeId = await _plannedRecipeIdFor(slot.id, date, programStart);
      final recipe = recipeId == null ? null : await _recipeById(recipeId);
      final macros = recipe == null ? const MacroSnapshot() : await computeRecipeMacros(recipe);

      final log = bySlot[slot.id];
      MealStatus status;
      MacroSnapshot? loggedMacros;
      int? logId;
      if (log == null) {
        status = MealStatus.planned;
      } else if (log.kcal == 0 && log.protein == 0 && log.fat == 0 && log.carbs == 0) {
        status = MealStatus.skipped;
        logId = log.id;
      } else {
        status = MealStatus.eaten;
        loggedMacros = MacroSnapshot(kcal: log.kcal, protein: log.protein, fat: log.fat, carbs: log.carbs);
        logId = log.id;
      }

      meals.add(PlannedMeal(
        slotId: slot.id,
        slotName: slot.name,
        time: slot.time,
        recipe: recipe,
        macros: macros,
        status: status,
        loggedMacros: loggedMacros,
        logEntryIsarId: logId,
      ));
    }

    final consumed = meals
        .where((m) => m.status == MealStatus.eaten && m.loggedMacros != null)
        .map((m) => m.loggedMacros!)
        .fold(const MacroSnapshot(), (a, b) => a + b);

    final target = MacroSnapshot(
      kcal: state.kcalTarget.toDouble(),
      protein: ((state.proteinTargetMin + state.proteinTargetMax) / 2).toDouble(),
      fat: state.fatsTarget.toDouble(),
      carbs: state.carbsTarget.toDouble(),
    );

    return DayPlan(date: _dayKey(date), meals: meals, target: target, consumed: consumed);
  }

  Future<void> markEaten(PlannedMeal meal, DateTime date) async {
    final entry = MealLogEntry()
      ..date = _dayKey(date)
      ..slotId = meal.slotId
      ..recipeExternalId = meal.recipe?.externalId
      ..grams = 0
      ..kcal = meal.macros.kcal
      ..protein = meal.macros.protein
      ..fat = meal.macros.fat
      ..carbs = meal.macros.carbs;
    await isar.writeTxn(() async {
      final existing = await isar.mealLogEntrys
          .filter()
          .dateEqualTo(_dayKey(date))
          .and()
          .slotIdEqualTo(meal.slotId)
          .findAllAny();
      for (final e in existing) {
        await isar.mealLogEntrys.delete(e.id);
      }
      await isar.mealLogEntrys.put(entry);
    });

    // Списываем контейнер для обед/ужин, если рецепт принадлежит какому-либо блоку.
    if ((meal.slotId == 'lunch' || meal.slotId == 'dinner') && meal.recipe != null) {
      final blockId = await _findBlockForRecipe(meal.recipe!.externalId, meal.slotId);
      if (blockId != null) {
        await cooking.consumeOne(blockExternalId: blockId, slot: meal.slotId);
      }
    }
  }

  Future<String?> _findBlockForRecipe(String recipeExternalId, String slot) async {
    final blocks = await isar.menuBlocks.where().findAllAny();
    for (final b in blocks) {
      final match = slot == 'lunch'
          ? b.lunchRecipeExternalId == recipeExternalId
          : b.dinnerRecipeExternalId == recipeExternalId;
      if (match) return b.externalId;
    }
    return null;
  }

  Future<void> markSkipped(PlannedMeal meal, DateTime date) async {
    final entry = MealLogEntry()
      ..date = _dayKey(date)
      ..slotId = meal.slotId
      ..recipeExternalId = meal.recipe?.externalId
      ..grams = 0
      ..kcal = 0
      ..protein = 0
      ..fat = 0
      ..carbs = 0;
    await isar.writeTxn(() async {
      final existing = await isar.mealLogEntrys
          .filter()
          .dateEqualTo(_dayKey(date))
          .and()
          .slotIdEqualTo(meal.slotId)
          .findAllAny();
      for (final e in existing) {
        await isar.mealLogEntrys.delete(e.id);
      }
      await isar.mealLogEntrys.put(entry);
    });
  }

  Future<void> resetMeal(PlannedMeal meal, DateTime date) async {
    if (meal.logEntryIsarId == null) return;
    await isar.writeTxn(() async {
      await isar.mealLogEntrys.delete(meal.logEntryIsarId!);
    });
  }
}

final nutritionServiceProvider = FutureProvider<NutritionService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  final constants = await ref.watch(rotationConstantsProvider.future);
  final cooking = await ref.watch(cookingServiceProvider.future);
  return NutritionService(isar, constants, cooking);
});

final dayPlanProvider = FutureProvider.family<DayPlan, DateTime>((ref, date) async {
  final service = await ref.watch(nutritionServiceProvider.future);
  final isar = await ref.watch(isarProvider.future);
  var state = await isar.appStates.get(0) ?? AppState();
  if (state.programStartDate == null) {
    state.programStartDate = DateTime(date.year, date.month, date.day);
    await isar.writeTxn(() async {
      await isar.appStates.put(state);
    });
  }
  return service.buildDayPlan(date, state);
});
