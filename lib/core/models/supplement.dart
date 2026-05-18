import 'package:isar_community/isar.dart';

part 'supplement.g.dart';

@collection
class Supplement {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;

  late String name;
  String dose = '';
  String purpose = '';
  List<SupplementTiming> timings = [];
}

@embedded
class SupplementTiming {
  String time = '';
  String? note;
  bool trainingDayOnly = false;
}
