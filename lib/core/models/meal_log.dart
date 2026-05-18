import 'package:isar_community/isar.dart';

part 'meal_log.g.dart';

@collection
class MealLogEntry {
  Id id = Isar.autoIncrement;

  @Index()
  late DateTime date;
  String slotId = '';

  String? recipeExternalId;
  String? productExternalId;
  double grams = 0;

  // КБЖУ-снапшот на момент записи — чтобы пересчёт DB не сдвигал историю.
  double kcal = 0;
  double protein = 0;
  double fat = 0;
  double carbs = 0;

  String? note;
}
