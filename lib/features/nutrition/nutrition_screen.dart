import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/isar_provider.dart';
import '../../core/db/isar_query_ext.dart';
import '../../core/models/container_stock.dart';
import '../../core/models/menu_block.dart';
import '../../core/models/recipe.dart';
import '../../core/services/cooking_service.dart';
import 'package:go_router/go_router.dart';

final _menuBlocksProvider = FutureProvider<List<MenuBlock>>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return isar.menuBlocks.where().findAllAny();
});

final _recipesProvider = FutureProvider<List<Recipe>>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return isar.recipes.where().findAllAny();
});

class NutritionScreen extends ConsumerWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Питание'),
          bottom: const TabBar(tabs: [
            Tab(text: 'Блоки меню'),
            Tab(text: 'Рецепты'),
          ]),
        ),
        body: const TabBarView(
          children: [
            _MenuBlocksTab(),
            _RecipesTab(),
          ],
        ),
      ),
    );
  }
}

class _MenuBlocksTab extends ConsumerWidget {
  const _MenuBlocksTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blocks = ref.watch(_menuBlocksProvider);
    final stocks = ref.watch(activeStocksProvider);
    return blocks.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (list) => ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: list.length,
        separatorBuilder: (_, __) => const SizedBox(height: 4),
        itemBuilder: (_, i) {
          final b = list[i];
          final activeForBlock = stocks.maybeWhen<List<ContainerStock>>(
            data: (all) => all.where((s) => s.blockExternalId == b.externalId).toList(),
            orElse: () => const [],
          );
          final remainingLunch = activeForBlock
              .where((s) => s.slot == 'lunch')
              .fold<int>(0, (sum, s) => sum + s.remainingCount);
          final remainingDinner = activeForBlock
              .where((s) => s.slot == 'dinner')
              .fold<int>(0, (sum, s) => sum + s.remainingCount);
          final hasActive = (remainingLunch + remainingDinner) > 0;
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ListTile(
              title: Text(b.name),
              subtitle: Text(
                hasActive
                    ? 'В холодильнике: $remainingLunch обед, $remainingDinner ужин'
                    : '${b.days} дн · ${b.cookSteps.length} шагов готовки · ${b.shoppingRaw.length} продуктов',
              ),
              trailing: FilledButton.tonalIcon(
                onPressed: () => context.push('/cook/${b.externalId}'),
                icon: const Icon(Icons.restaurant_menu, size: 18),
                label: const Text('Готовить'),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RecipesTab extends ConsumerWidget {
  const _RecipesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipes = ref.watch(_recipesProvider);
    return recipes.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (list) => ListView.separated(
        itemCount: list.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final r = list[i];
          return ListTile(
            title: Text(r.name),
            subtitle: Text(r.tags.join(' · ')),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/recipe/${r.externalId}'),
          );
        },
      ),
    );
  }
}
