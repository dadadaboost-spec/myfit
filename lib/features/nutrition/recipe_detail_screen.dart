import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/isar_provider.dart';
import '../../core/db/isar_query_ext.dart';
import '../../core/models/product.dart';
import '../../core/models/recipe.dart';
import '../../core/services/nutrition_service.dart';
import '../../core/services/recipe_sharing_service.dart';

final _recipeProvider = FutureProvider.family<Recipe?, String>((ref, externalId) async {
  final isar = await ref.watch(isarProvider.future);
  return isar.recipes.filter().externalIdEqualTo(externalId).findFirstAny();
});

final _productForIngredientProvider =
    FutureProvider.family<Product?, String>((ref, productExternalId) async {
  final isar = await ref.watch(isarProvider.future);
  return isar.products.filter().externalIdEqualTo(productExternalId).findFirstAny();
});

class RecipeDetailScreen extends ConsumerWidget {
  const RecipeDetailScreen({super.key, required this.externalId});
  final String externalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipe = ref.watch(_recipeProvider(externalId));
    return Scaffold(
      appBar: AppBar(
        title: recipe.maybeWhen(
          data: (r) => Text(r?.name ?? 'Рецепт'),
          orElse: () => const Text('Рецепт'),
        ),
        actions: [
          IconButton(
            tooltip: 'Поделиться',
            icon: const Icon(Icons.share_outlined),
            onPressed: () async {
              final r = await ref.read(_recipeProvider(externalId).future);
              if (r == null) return;
              final svc = await ref.read(recipeSharingServiceProvider.future);
              await svc.share(r);
            },
          ),
        ],
      ),
      body: recipe.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (r) {
          if (r == null) return const Center(child: Text('Рецепт не найден'));
          return _RecipeContent(recipe: r);
        },
      ),
    );
  }
}

class _RecipeContent extends ConsumerWidget {
  const _RecipeContent({required this.recipe});
  final Recipe recipe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final macrosFut = ref.watch(_recipeMacrosProvider(recipe.externalId));
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        if (recipe.tags.isNotEmpty) Wrap(
          spacing: 6, runSpacing: 6,
          children: recipe.tags.map((t) => Chip(label: Text(t), visualDensity: VisualDensity.compact)).toList(),
        ),
        const SizedBox(height: 12),
        macrosFut.when(
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
          data: (m) => Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _MacroChip(label: 'ккал', value: m.kcal.round().toString()),
                  _MacroChip(label: 'белок', value: m.protein.round().toString()),
                  _MacroChip(label: 'жиры', value: m.fat.round().toString()),
                  _MacroChip(label: 'углев.', value: m.carbs.round().toString()),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text('Ингредиенты', style: Theme.of(context).textTheme.titleSmall),
        ),
        ...recipe.ingredients.map((i) => _IngredientTile(ing: i)),
        if (recipe.steps.isNotEmpty) ...[
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text('Шаги', style: Theme.of(context).textTheme.titleSmall),
          ),
          ...recipe.steps.asMap().entries.map((e) => _StepTile(index: e.key, step: e.value)),
        ],
      ],
    );
  }
}

final _recipeMacrosProvider = FutureProvider.family<MacroSnapshot, String>((ref, externalId) async {
  final svc = await ref.watch(nutritionServiceProvider.future);
  final isar = await ref.watch(isarProvider.future);
  final r = await isar.recipes.filter().externalIdEqualTo(externalId).findFirstAny();
  if (r == null) return const MacroSnapshot();
  return svc.computeRecipeMacros(r);
});

class _MacroChip extends StatelessWidget {
  const _MacroChip({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.titleMedium),
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.outline,
        )),
      ],
    );
  }
}

class _IngredientTile extends ConsumerWidget {
  const _IngredientTile({required this.ing});
  final RecipeIngredient ing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prod = ref.watch(_productForIngredientProvider(ing.productExternalId));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              prod.maybeWhen(data: (p) => p?.name ?? ing.productExternalId, orElse: () => '...'),
            ),
          ),
          Text('${ing.grams.toStringAsFixed(0)} г',
              style: TextStyle(color: Theme.of(context).colorScheme.outline)),
          if (ing.note != null) Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text('(${ing.note})',
                style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.index, required this.step});
  final int index;
  final RecipeStep step;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: cs.primaryContainer,
            child: Text('${index + 1}',
                style: TextStyle(color: cs.onPrimaryContainer, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(step.text)),
          if (step.timerSec != null) Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text('${(step.timerSec! / 60).round()} мин',
                style: TextStyle(color: cs.tertiary, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
