import 'package:isar_community/isar.dart';

part 'product.g.dart';

@collection
class Product {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;

  late String name;
  late double kcal100;
  late double p100;
  late double f100;
  late double c100;

  String category = 'прочее';
  bool isCustom = false;

  String? sourceProductExternalId;
  double? yieldFromSource;
  String? cookingMethod;

  List<ProductUnitOption> unitOptions = [];
}

@embedded
class ProductUnitOption {
  String name = '';
  double grams = 0;
}
