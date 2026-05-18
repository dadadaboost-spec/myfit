import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';

import '../db/isar_provider.dart';
import '../db/isar_query_ext.dart';
import '../models/container_stock.dart';
import '../models/menu_block.dart';

class CookingService {
  CookingService(this.isar);
  final Isar isar;

  /// Списать одну порцию из пула для указанного блока и слота (если есть).
  /// Возвращает true, если списали; false если ничего не было.
  Future<bool> consumeOne({required String blockExternalId, required String slot}) async {
    final stock = await isar.containerStocks
        .filter()
        .blockExternalIdEqualTo(blockExternalId)
        .and()
        .slotEqualTo(slot)
        .and()
        .remainingCountGreaterThan(0)
        .sortByPreparedDate()
        .findFirstAny();
    if (stock == null) return false;
    stock.remainingCount -= 1;
    await isar.writeTxn(() async {
      await isar.containerStocks.put(stock);
    });
    return true;
  }

  /// «Готовка завершена» — создаёт ContainerStock для блока.
  Future<void> finishCooking({
    required MenuBlock block,
    DateTime? at,
  }) async {
    final prepared = at ?? DateTime.now();
    final lunchCount = block.packing
        .where((p) => p.container.toLowerCase().contains('обед'))
        .fold(0, (sum, p) => sum + _multiplierFromLabel(p.container));
    final dinnerCount = block.packing
        .where((p) => p.container.toLowerCase().contains('ужин'))
        .fold(0, (sum, p) => sum + _multiplierFromLabel(p.container));

    final lunchStock = ContainerStock()
      ..blockExternalId = block.externalId
      ..slot = 'lunch'
      ..recipeExternalId = block.lunchRecipeExternalId
      ..totalCount = lunchCount == 0 ? block.days : lunchCount
      ..remainingCount = lunchCount == 0 ? block.days : lunchCount
      ..preparedDate = prepared
      ..expiresAt = prepared.add(Duration(days: block.days))
      ..label = '${block.name} — обед';

    final dinnerStock = ContainerStock()
      ..blockExternalId = block.externalId
      ..slot = 'dinner'
      ..recipeExternalId = block.dinnerRecipeExternalId
      ..totalCount = dinnerCount == 0 ? (block.days - 1) : dinnerCount
      ..remainingCount = dinnerCount == 0 ? (block.days - 1) : dinnerCount
      ..preparedDate = prepared
      ..expiresAt = prepared.add(Duration(days: block.days))
      ..label = '${block.name} — ужин';

    await isar.writeTxn(() async {
      await isar.containerStocks.put(lunchStock);
      if (dinnerStock.totalCount > 0) {
        await isar.containerStocks.put(dinnerStock);
      }
    });
  }

  /// «Обед 1–3 (×3)» → 3.  «Ужин день 1» → 1.
  int _multiplierFromLabel(String label) {
    final match = RegExp(r'×\s*(\d+)').firstMatch(label);
    if (match != null) return int.parse(match.group(1)!);
    return 1;
  }

  Future<List<ContainerStock>> stocksForBlock(String blockExternalId) {
    return isar.containerStocks
        .filter()
        .blockExternalIdEqualTo(blockExternalId)
        .findAllAny();
  }

  Future<List<ContainerStock>> allActiveStocks() {
    return isar.containerStocks
        .filter()
        .remainingCountGreaterThan(0)
        .findAllAny();
  }
}

final cookingServiceProvider = FutureProvider<CookingService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return CookingService(isar);
});

final activeStocksProvider = FutureProvider<List<ContainerStock>>((ref) async {
  final svc = await ref.watch(cookingServiceProvider.future);
  return svc.allActiveStocks();
});
