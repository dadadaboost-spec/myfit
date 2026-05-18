import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/db/isar_provider.dart';
import '../../core/db/isar_query_ext.dart';
import '../../core/models/workout_day.dart';
import '../../core/services/cooking_service.dart';
import '../../core/services/health_service.dart';
import '../../core/services/nutrition_service.dart';
import '../../core/services/supplement_service.dart';
import '../../core/services/water_service.dart';

final _todayProvider = Provider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
});

final _todayWorkoutProvider = FutureProvider<WorkoutDay?>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  final wd = DateTime.now().weekday;
  final dayNum = switch (wd) {
    DateTime.monday => 1,
    DateTime.tuesday => 2,
    DateTime.thursday => 3,
    DateTime.friday => 4,
    _ => null,
  };
  if (dayNum == null) return null;
  return isar.workoutDays.filter().dayNumEqualTo(dayNum).findFirstAny();
});

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(_todayProvider);
    final dayPlan = ref.watch(dayPlanProvider(today));
    final workout = ref.watch(_todayWorkoutProvider);
    final title = DateFormat('EEEE, d MMMM', 'ru').format(today);

    return Scaffold(
      appBar: AppBar(title: Text(_capitalize(title))),
      body: dayPlan.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Ошибка: $e')),
        data: (plan) {
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(dayPlanProvider(today)),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                _DailyTotalsCard(plan: plan),
                const SizedBox(height: 12),
                _HealthBanner(),
                const SizedBox(height: 16),
                ...plan.meals.map((m) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _MealCard(meal: m, date: today),
                )),
                const SizedBox(height: 16),
                _WaterCard(date: today),
                const SizedBox(height: 8),
                _SupplementsCard(date: today),
                const SizedBox(height: 8),
                workout.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                  data: (w) => w == null
                      ? const _RestDayCard()
                      : _WorkoutTeaserCard(day: w),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

String _capitalize(String s) => s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

class _DailyTotalsCard extends StatelessWidget {
  const _DailyTotalsCard({required this.plan});
  final DayPlan plan;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final kcalPct = (plan.consumed.kcal / plan.target.kcal).clamp(0.0, 1.0);
    final pPct = (plan.consumed.protein / plan.target.protein).clamp(0.0, 1.0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Сегодня', style: Theme.of(context).textTheme.titleMedium),
                Text(
                  '${plan.consumed.kcal.round()} / ${plan.target.kcal.round()} ккал',
                  style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: kcalPct,
                minHeight: 10,
              ),
            ),
            const SizedBox(height: 14),
            _MacroRow(
              label: 'Белок',
              value: plan.consumed.protein.round(),
              target: plan.target.protein.round(),
              pct: pPct,
              color: cs.tertiary,
            ),
            const SizedBox(height: 6),
            _MacroRow(
              label: 'Жиры',
              value: plan.consumed.fat.round(),
              target: plan.target.fat.round(),
              pct: (plan.consumed.fat / plan.target.fat).clamp(0.0, 1.0),
              color: cs.secondary,
            ),
            const SizedBox(height: 6),
            _MacroRow(
              label: 'Углеводы',
              value: plan.consumed.carbs.round(),
              target: plan.target.carbs.round(),
              pct: (plan.consumed.carbs / plan.target.carbs).clamp(0.0, 1.0),
              color: cs.primaryContainer,
            ),
          ],
        ),
      ),
    );
  }
}

class _MacroRow extends StatelessWidget {
  const _MacroRow({
    required this.label,
    required this.value,
    required this.target,
    required this.pct,
    required this.color,
  });
  final String label;
  final int value;
  final int target;
  final double pct;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 72, child: Text(label)),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct, minHeight: 6, valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 64,
          child: Text('$value / $target', textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }
}

class _MealCard extends ConsumerWidget {
  const _MealCard({required this.meal, required this.date});
  final PlannedMeal meal;
  final DateTime date;

  Color _statusColor(BuildContext c) {
    final cs = Theme.of(c).colorScheme;
    return switch (meal.status) {
      MealStatus.eaten => cs.primary,
      MealStatus.skipped => cs.error,
      MealStatus.planned => cs.outline,
    };
  }

  IconData _statusIcon() => switch (meal.status) {
        MealStatus.eaten => Icons.check_circle,
        MealStatus.skipped => Icons.cancel,
        MealStatus.planned => Icons.radio_button_unchecked,
      };

  String _statusText() => switch (meal.status) {
        MealStatus.eaten => 'Съел',
        MealStatus.skipped => 'Пропустил',
        MealStatus.planned => 'Запланировано',
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasRecipe = meal.recipe != null;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_statusIcon(), color: _statusColor(context), size: 22),
                const SizedBox(width: 10),
                Text(meal.time,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.outline,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    )),
                const SizedBox(width: 10),
                Expanded(child: Text(meal.slotName, style: Theme.of(context).textTheme.titleSmall)),
                Text(
                  '${meal.macros.kcal.round()} ккал',
                  style: TextStyle(color: Theme.of(context).colorScheme.outline),
                ),
              ],
            ),
            if (hasRecipe) Padding(
              padding: const EdgeInsets.only(left: 32, top: 4),
              child: Text(
                meal.recipe!.name,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 32, top: 2, bottom: 4),
              child: Text(
                'Б ${meal.macros.protein.round()} · Ж ${meal.macros.fat.round()} · У ${meal.macros.carbs.round()}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 24, top: 4),
              child: Row(
                children: [
                  if (meal.status == MealStatus.planned) ...[
                    FilledButton.tonalIcon(
                      onPressed: () async {
                        final svc = await ref.read(nutritionServiceProvider.future);
                        await svc.markEaten(meal, date);
                        ref.invalidate(dayPlanProvider(date));
                        ref.invalidate(activeStocksProvider);
                      },
                      icon: const Icon(Icons.check, size: 18),
                      label: const Text('Съел'),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () async {
                        final svc = await ref.read(nutritionServiceProvider.future);
                        await svc.markSkipped(meal, date);
                        ref.invalidate(dayPlanProvider(date));
                      },
                      child: const Text('Пропустить'),
                    ),
                  ] else ...[
                    Text(_statusText(),
                        style: TextStyle(color: _statusColor(context), fontWeight: FontWeight.w500)),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () async {
                        final svc = await ref.read(nutritionServiceProvider.future);
                        await svc.resetMeal(meal, date);
                        ref.invalidate(dayPlanProvider(date));
                        ref.invalidate(activeStocksProvider);
                      },
                      icon: const Icon(Icons.undo, size: 18),
                      label: const Text('Сброс'),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RestDayCard extends StatelessWidget {
  const _RestDayCard();
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.hotel_outlined),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'День отдыха. Гейнер — 1 приём, не забудь ZMA перед сном.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthBanner extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(healthSummaryProvider);
    return s.maybeWhen(
      data: (summary) {
        if ((summary.steps ?? 0) == 0 && (summary.sleepMinutes ?? 0) == 0) {
          return const SizedBox.shrink();
        }
        final cs = Theme.of(context).colorScheme;
        return Card(
          color: cs.surfaceContainerHighest,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.favorite_outline, color: cs.primary),
                const SizedBox(width: 10),
                if (summary.steps != null) ...[
                  Text('${summary.steps} шагов'),
                  const SizedBox(width: 16),
                ],
                if (summary.sleepMinutes != null && summary.sleepMinutes! > 0)
                  Text('${(summary.sleepMinutes! / 60).toStringAsFixed(1)} ч сна'),
              ],
            ),
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}

class _WaterCard extends ConsumerWidget {
  const _WaterCard({required this.date});
  final DateTime date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(waterTotalProvider(date));
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.water_drop_outlined),
                const SizedBox(width: 10),
                Text('Вода', style: Theme.of(context).textTheme.titleSmall),
                const Spacer(),
                total.when(
                  loading: () => const Text('...'),
                  error: (_, __) => const Text('—'),
                  data: (ml) => Text(
                    '${(ml / 1000).toStringAsFixed(1)} / 3.5 л',
                    style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            total.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const SizedBox(height: 8),
              data: (ml) => ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (ml / 3500).clamp(0.0, 1.0),
                  minHeight: 6,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _WaterBtn(label: '+250 мл', onTap: () async {
                  final svc = await ref.read(waterServiceProvider.future);
                  await svc.add(250, date);
                  ref.invalidate(waterTotalProvider(date));
                }),
                const SizedBox(width: 8),
                _WaterBtn(label: '+500 мл', onTap: () async {
                  final svc = await ref.read(waterServiceProvider.future);
                  await svc.add(500, date);
                  ref.invalidate(waterTotalProvider(date));
                }),
                const Spacer(),
                TextButton.icon(
                  icon: const Icon(Icons.undo, size: 18),
                  label: const Text('Отмена'),
                  onPressed: () async {
                    final svc = await ref.read(waterServiceProvider.future);
                    await svc.undoLast(date);
                    ref.invalidate(waterTotalProvider(date));
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _WaterBtn extends StatelessWidget {
  const _WaterBtn({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return FilledButton.tonal(onPressed: onTap, child: Text(label));
  }
}

class _SupplementsCard extends ConsumerWidget {
  const _SupplementsCard({required this.date});
  final DateTime date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final doses = ref.watch(todaySupplementsProvider(date));
    return Card(
      child: doses.when(
        loading: () => const Padding(padding: EdgeInsets.all(16), child: Text('...')),
        error: (e, _) => Padding(padding: const EdgeInsets.all(16), child: Text('$e')),
        data: (list) {
          final takenCount = list.where((d) => d.taken).length;
          return ExpansionTile(
            shape: const Border(),
            collapsedShape: const Border(),
            tilePadding: const EdgeInsets.symmetric(horizontal: 16),
            leading: const Icon(Icons.science_outlined),
            title: const Text('Спортпит'),
            subtitle: Text('Принято $takenCount / ${list.length}'),
            childrenPadding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            children: list.map((d) => ListTile(
              dense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              leading: SizedBox(
                width: 48,
                child: Text(d.time,
                    style: TextStyle(color: cs.outline,
                      fontFeatures: const [FontFeature.tabularFigures()])),
              ),
              title: Text(d.supplement.name),
              subtitle: Text('${d.supplement.dose}${d.note != null ? " · ${d.note}" : ""}'),
              trailing: IconButton(
                icon: Icon(
                  d.taken ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: d.taken ? cs.primary : cs.outline,
                ),
                onPressed: () async {
                  final svc = await ref.read(supplementServiceProvider.future);
                  await svc.toggleTaken(d, date);
                  ref.invalidate(todaySupplementsProvider(date));
                },
              ),
            )).toList(),
          );
        },
      ),
    );
  }
}

class _WorkoutTeaserCard extends StatelessWidget {
  const _WorkoutTeaserCard({required this.day});
  final WorkoutDay day;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.push('/workout/${day.dayNum}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.fitness_center),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Тренировка: день ${day.dayNum} — ${day.name}',
                        style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 4),
                    Text('${day.blocks.length} упражнений · ~${day.estimatedMin} мин'),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
