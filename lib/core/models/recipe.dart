import 'package:isar_community/isar.dart';

part 'recipe.g.dart';

@collection
class Recipe {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;

  late String name;
  String? photoPath;
  int servings = 1;
  List<String> tags = [];

  List<RecipeIngredient> ingredients = [];
  List<RecipeStep> steps = [];
}

@embedded
class RecipeIngredient {
  String productExternalId = '';
  double grams = 0;
  String? note;
  String? alt;

  // Если ингредиент описывает готовый продукт, но мы хотим знать сырой исходник
  // (для расчёта списка покупок): from.productExternalId / from.grams.
  String? sourceProductExternalId;
  double? sourceGrams;
}

@embedded
class RecipeStep {
  String text = '';
  int? timerSec;
  String? warning;
}
