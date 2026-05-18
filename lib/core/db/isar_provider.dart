import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../models/product.dart';
import '../models/recipe.dart';
import '../models/menu_block.dart';
import '../models/meal_log.dart';
import '../models/exercise.dart';
import '../models/workout_day.dart';
import '../models/workout_session.dart';
import '../models/supplement.dart';
import '../models/water_log.dart';
import '../models/app_state.dart';
import '../models/container_stock.dart';
import '../models/supplement_log.dart';
import '../models/body_weight_log.dart';

final isarProvider = FutureProvider<Isar>((ref) async {
  // На вебе Isar пишет в IndexedDB и не использует path; на нативных платформах
  // нужен путь к каталогу документов.
  final path = kIsWeb ? '' : (await getApplicationDocumentsDirectory()).path;
  return Isar.open(
    [
      ProductSchema,
      RecipeSchema,
      MenuBlockSchema,
      MealLogEntrySchema,
      ExerciseSchema,
      WorkoutDaySchema,
      WorkoutSessionSchema,
      SupplementSchema,
      WaterLogSchema,
      AppStateSchema,
      ContainerStockSchema,
      SupplementLogSchema,
      BodyWeightLogSchema,
    ],
    directory: path,
    name: 'myfit',
    inspector: true,
  );
});
