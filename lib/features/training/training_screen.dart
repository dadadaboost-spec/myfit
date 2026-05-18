import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/db/isar_provider.dart';
import '../../core/db/isar_query_ext.dart';
import '../../core/models/workout_day.dart';

final _workoutDaysProvider = FutureProvider<List<WorkoutDay>>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return isar.workoutDays.where().sortByDayNum().findAllAny();
});

class TrainingScreen extends ConsumerWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final days = ref.watch(_workoutDaysProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Тренировки')),
      body: days.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (list) => ListView.separated(
          itemCount: list.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final d = list[i];
            return ListTile(
              leading: CircleAvatar(child: Text('${d.dayNum}')),
              title: Text(d.name),
              subtitle: Text('${d.blocks.length} упр. · ~${d.estimatedMin} мин · разминка ${d.warmup.length} шагов'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/workout/${d.dayNum}'),
            );
          },
        ),
      ),
    );
  }
}
