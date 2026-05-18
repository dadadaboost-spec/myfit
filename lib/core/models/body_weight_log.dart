import 'package:isar_community/isar.dart';

part 'body_weight_log.g.dart';

@collection
class BodyWeightLog {
  Id id = Isar.autoIncrement;

  @Index()
  late DateTime date;
  late double kg;
  String source = 'manual'; // 'manual' | 'healthkit'
}
