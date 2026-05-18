import 'package:isar_community/isar.dart';

part 'container_stock.g.dart';

/// Пул готовых порций после готовки блока.
/// Одна запись = один тип контейнера (например «обед блока А»),
/// totalCount = сколько приготовили, remainingCount = сколько осталось.
@collection
class ContainerStock {
  Id id = Isar.autoIncrement;

  @Index()
  late String blockExternalId;        // "block_A" / "block_B" / ...
  late String slot;                   // "lunch" | "dinner"
  String? recipeExternalId;           // ссылка на рецепт порции

  int totalCount = 0;
  int remainingCount = 0;

  late DateTime preparedDate;
  DateTime? expiresAt;                // preparedDate + 3*24h (для риса меньше)

  String label = '';                  // отображаемое имя ("Обед блока А — курица+гречка")
}
