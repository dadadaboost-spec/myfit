import 'package:isar_community/isar.dart';

part 'workout_day.g.dart';

@collection
class WorkoutDay {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late int dayNum;

  late String name;
  int estimatedMin = 0;

  List<WorkoutBlock> blocks = [];
  List<WarmupStep> warmup = [];
}

@embedded
class WorkoutBlock {
  String role = '';
  String versionAExerciseExternalId = '';
  String versionBExerciseExternalId = '';
  int sets = 0;
  String reps = '';
  int restSec = 0;
}

@embedded
class WarmupStep {
  String name = '';
  int durationSec = 0;
  String purpose = '';
}
