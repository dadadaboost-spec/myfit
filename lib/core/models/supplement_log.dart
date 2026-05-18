import 'package:isar_community/isar.dart';

part 'supplement_log.g.dart';

@collection
class SupplementLog {
  Id id = Isar.autoIncrement;

  @Index()
  late DateTime date;
  late String supplementExternalId;
  late String timeSlot;     // "HH:mm" из SupplementTiming
  bool taken = true;
}
