import 'package:isar_community/isar.dart';

part 'exercise.g.dart';

@collection
class Exercise {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;

  late String ru;
  String? exerciseDbId;
  List<String> muscles = [];
  String? youtube;
}
