import 'package:isar_community/isar.dart';

part 'workout_session.g.dart';

@collection
class WorkoutSession {
  Id id = Isar.autoIncrement;

  @Index()
  late DateTime date;
  int dayNum = 0;
  String version = 'A';

  List<WorkoutSetLog> sets = [];
  String? note;
}

@embedded
class WorkoutSetLog {
  String exerciseExternalId = '';
  int setNumber = 1;
  double weight = 0;
  int reps = 0;
  int? rpe;
  int? restActualSec;
  String? note;
}
