import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:isar_community/isar.dart';

import '../models/product.dart';
import '../models/recipe.dart';
import '../models/menu_block.dart';
import '../models/exercise.dart';
import '../models/workout_day.dart';
import '../models/supplement.dart';
import '../models/app_state.dart';

class Seeder {
  Seeder(this.isar);
  final Isar isar;

  static const _currentVersion = 1;

  Future<void> runIfNeeded() async {
    final state = await isar.appStates.get(0) ?? AppState();
    if (state.seedVersion >= _currentVersion) return;

    final products  = jsonDecode(await rootBundle.loadString('assets/seed/products.json'))  as Map<String, dynamic>;
    final nutrition = jsonDecode(await rootBundle.loadString('assets/seed/nutrition.json')) as Map<String, dynamic>;
    final training  = jsonDecode(await rootBundle.loadString('assets/seed/training.json'))  as Map<String, dynamic>;

    await isar.writeTxn(() async {
      await _seedProducts(products);
      await _seedRecipes(nutrition);
      await _seedMenuBlocks(nutrition);
      await _seedSupplements(nutrition);
      await _seedExercises(training);
      await _seedWorkoutDays(training);
      await _seedAppState(nutrition, state);
    });
  }

  Future<void> _seedProducts(Map<String, dynamic> json) async {
    final list = (json['products'] as List).cast<Map<String, dynamic>>();
    final products = list.map((p) {
      final from = p['from'] as Map<String, dynamic>?;
      final units = (p['unitOptions'] as List?)?.cast<Map<String, dynamic>>() ?? const [];
      return Product()
        ..externalId = p['id'] as String
        ..name       = p['name'] as String
        ..kcal100    = (p['kcal100'] as num).toDouble()
        ..p100       = (p['p100'] as num).toDouble()
        ..f100       = (p['f100'] as num).toDouble()
        ..c100       = (p['c100'] as num).toDouble()
        ..category   = (p['category'] as String?) ?? 'прочее'
        ..sourceProductExternalId = from?['productId'] as String?
        ..yieldFromSource         = (from?['yield'] as num?)?.toDouble()
        ..cookingMethod           = from?['method'] as String?
        ..unitOptions = units.map((u) => ProductUnitOption()
          ..name = u['name'] as String
          ..grams = (u['grams'] as num).toDouble()).toList();
    }).toList();
    await isar.products.putAll(products);
  }

  Future<void> _seedRecipes(Map<String, dynamic> json) async {
    final list = (json['recipes'] as List).cast<Map<String, dynamic>>();
    final recipes = list.map((r) {
      final ingredients = (r['ingredients'] as List).cast<Map<String, dynamic>>().map((i) {
        final from = i['from'] as Map<String, dynamic>?;
        return RecipeIngredient()
          ..productExternalId = i['productId'] as String
          ..grams             = (i['grams'] as num).toDouble()
          ..note              = i['note'] as String?
          ..alt               = i['alt'] as String?
          ..sourceProductExternalId = from?['productId'] as String?
          ..sourceGrams             = (from?['grams'] as num?)?.toDouble();
      }).toList();
      final steps = ((r['steps'] as List?) ?? const []).cast<Map<String, dynamic>>().map((s) {
        return RecipeStep()
          ..text = s['text'] as String
          ..timerSec = (s['timerSec'] as num?)?.toInt()
          ..warning = s['warning'] as String?;
      }).toList();
      return Recipe()
        ..externalId  = r['id'] as String
        ..name        = r['name'] as String
        ..servings    = (r['servings'] as num?)?.toInt() ?? 1
        ..tags        = ((r['tags'] as List?) ?? const []).cast<String>()
        ..ingredients = ingredients
        ..steps       = steps;
    }).toList();
    await isar.recipes.putAll(recipes);
  }

  Future<void> _seedMenuBlocks(Map<String, dynamic> json) async {
    final list = (json['menuBlocks'] as List).cast<Map<String, dynamic>>();
    final blocks = list.map((b) {
      final prep = (b['prep'] as Map<String, dynamic>?) ?? const {};
      final shopping = ((prep['shoppingRaw'] as List?) ?? const []).cast<Map<String, dynamic>>().map((s) => ShoppingItem()
        ..productExternalId = s['productId'] as String
        ..grams             = (s['grams'] as num).toDouble()
        ..note              = s['note'] as String?).toList();
      final cook = ((prep['cookSteps'] as List?) ?? const []).cast<Map<String, dynamic>>().map((c) => CookStep()
        ..text     = c['text'] as String
        ..timerSec = (c['timerSec'] as num?)?.toInt()
        ..warning  = c['warning'] as String?).toList();
      final packing = ((prep['packing'] as List?) ?? const []).cast<Map<String, dynamic>>().map((p) {
        final items = ((p['items'] as List?) ?? const []).cast<Map<String, dynamic>>().map((i) => PackingItem()
          ..name = i['name'] as String
          ..grams = (i['grams'] as num).toDouble()
          ..note = i['note'] as String?).toList();
        return PackingContainer()
          ..container = p['container'] as String
          ..items     = items;
      }).toList();
      return MenuBlock()
        ..externalId            = b['id'] as String
        ..name                  = b['name'] as String
        ..days                  = (b['days'] as num?)?.toInt() ?? 3
        ..lunchRecipeExternalId = b['lunchRecipeId'] as String?
        ..dinnerRecipeExternalId= b['dinnerRecipeId'] as String?
        ..shoppingRaw           = shopping
        ..cookSteps             = cook
        ..packing               = packing
        ..notes                 = ((prep['notes'] as List?) ?? const []).cast<String>();
    }).toList();
    await isar.menuBlocks.putAll(blocks);
  }

  Future<void> _seedSupplements(Map<String, dynamic> json) async {
    final list = (json['supplements'] as List).cast<Map<String, dynamic>>();
    final supps = list.map((s) {
      final timings = ((s['timing'] as List?) ?? const []).cast<Map<String, dynamic>>().map((t) => SupplementTiming()
        ..time             = t['time'] as String
        ..note             = t['note'] as String?
        ..trainingDayOnly  = (t['trainingDayOnly'] as bool?) ?? false).toList();
      return Supplement()
        ..externalId = s['id'] as String
        ..name       = s['name'] as String
        ..dose       = (s['dose'] as String?) ?? ''
        ..purpose    = (s['purpose'] as String?) ?? ''
        ..timings    = timings;
    }).toList();
    await isar.supplements.putAll(supps);
  }

  Future<void> _seedExercises(Map<String, dynamic> json) async {
    final list = (json['exercises'] as List).cast<Map<String, dynamic>>();
    final exs = list.map((e) => Exercise()
      ..externalId   = e['id'] as String
      ..ru           = e['ru'] as String
      ..exerciseDbId = e['exerciseDbId'] as String?
      ..muscles      = ((e['muscles'] as List?) ?? const []).cast<String>()
      ..youtube      = e['youtube'] as String?).toList();
    await isar.exercises.putAll(exs);
  }

  Future<void> _seedWorkoutDays(Map<String, dynamic> json) async {
    final days = (json['workoutDays'] as List).cast<Map<String, dynamic>>();
    final warmups = { for (final w in (json['warmups'] as List).cast<Map<String, dynamic>>()) (w['dayNum'] as num).toInt(): w };
    final workoutDays = days.map((d) {
      final dayNum = (d['dayNum'] as num).toInt();
      final blocks = (d['blocks'] as List).cast<Map<String, dynamic>>().map((b) => WorkoutBlock()
        ..role                       = b['role'] as String
        ..versionAExerciseExternalId = b['versionA'] as String
        ..versionBExerciseExternalId = b['versionB'] as String
        ..sets                       = (b['sets'] as num).toInt()
        ..reps                       = b['reps'] as String
        ..restSec                    = (b['restSec'] as num).toInt()).toList();
      final warmup = ((warmups[dayNum]?['steps'] as List?) ?? const []).cast<Map<String, dynamic>>().map((s) => WarmupStep()
        ..name        = s['name'] as String
        ..durationSec = (s['durationSec'] as num).toInt()
        ..purpose     = s['purpose'] as String).toList();
      return WorkoutDay()
        ..dayNum       = dayNum
        ..name         = d['name'] as String
        ..estimatedMin = (d['estimatedMin'] as num).toInt()
        ..blocks       = blocks
        ..warmup       = warmup;
    }).toList();
    await isar.workoutDays.putAll(workoutDays);
  }

  Future<void> _seedAppState(Map<String, dynamic> json, AppState state) async {
    final profile = json['userProfile'] as Map<String, dynamic>?;
    final targets = json['dailyTargets'] as Map<String, dynamic>?;
    final protein = targets?['protein'] as Map<String, dynamic>?;
    state
      ..heightCm = (profile?['height'] as num?)?.toInt() ?? state.heightCm
      ..weightKg = (profile?['weight'] as num?)?.toDouble() ?? state.weightKg
      ..goal = (profile?['goal'] as String?) ?? state.goal
      ..kcalTarget = (targets?['kcal'] as num?)?.toInt() ?? state.kcalTarget
      ..proteinTargetMin = (protein?['min'] as num?)?.toInt() ?? state.proteinTargetMin
      ..proteinTargetMax = (protein?['max'] as num?)?.toInt() ?? state.proteinTargetMax
      ..carbsTarget = (targets?['carbs'] as num?)?.toInt() ?? state.carbsTarget
      ..fatsTarget = (targets?['fats'] as num?)?.toInt() ?? state.fatsTarget
      ..waterTargetMl = (targets?['water_ml'] as num?)?.toInt() ?? state.waterTargetMl
      ..seedVersion = _currentVersion;
    await isar.appStates.put(state);
  }
}
