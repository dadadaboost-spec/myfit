import 'package:isar_community/isar.dart';

part 'app_state.g.dart';

/// Синглтон-запись для глобальных настроек и версии сидера.
@collection
class AppState {
  Id id = 0;

  int seedVersion = 0;

  // Профиль
  int heightCm = 185;
  double weightKg = 71;
  int? ageYears;
  String goal = 'набор массы';

  // Цели
  int kcalTarget = 3200;
  int proteinTargetMin = 165;
  int proteinTargetMax = 175;
  int carbsTarget = 380;
  int fatsTarget = 110;
  int waterTargetMl = 3500;

  DateTime? programStartDate;
}
