import 'package:isar_community/isar.dart';

part 'menu_block.g.dart';

@collection
class MenuBlock {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;

  late String name;
  int days = 3;
  String? lunchRecipeExternalId;
  String? dinnerRecipeExternalId;

  List<ShoppingItem> shoppingRaw = [];
  List<CookStep> cookSteps = [];
  List<PackingContainer> packing = [];
  List<String> notes = [];
}

@embedded
class ShoppingItem {
  String productExternalId = '';
  double grams = 0;
  String? note;
}

@embedded
class CookStep {
  String text = '';
  int? timerSec;
  String? warning;
}

@embedded
class PackingContainer {
  String container = '';
  List<PackingItem> items = [];
}

@embedded
class PackingItem {
  String name = '';
  double grams = 0;
  String? note;
}
