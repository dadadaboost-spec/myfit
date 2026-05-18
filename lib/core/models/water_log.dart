import 'package:isar_community/isar.dart';

part 'water_log.g.dart';

@collection
class WaterLog {
  Id id = Isar.autoIncrement;

  @Index()
  late DateTime date;
  int ml = 0;
}
