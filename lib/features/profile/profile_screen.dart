import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/isar_provider.dart';
import '../../core/models/app_state.dart';
import '../../core/services/health_service.dart';
import '../../core/services/notifications_service.dart';

final _appStateProvider = FutureProvider<AppState?>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return isar.appStates.get(0);
});

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(_appStateProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Профиль')),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (s) => ListView(
          children: [
            ListTile(title: const Text('Рост'),  trailing: Text('${s!.heightCm} см')),
            ListTile(title: const Text('Вес'),   trailing: Text('${s.weightKg} кг')),
            ListTile(title: const Text('Цель'),  trailing: Text(s.goal)),
            const Divider(),
            ListTile(title: const Text('Калории'), trailing: Text('${s.kcalTarget}')),
            ListTile(title: const Text('Белок'),   trailing: Text('${s.proteinTargetMin}–${s.proteinTargetMax}')),
            ListTile(title: const Text('Углеводы'),trailing: Text('${s.carbsTarget}')),
            ListTile(title: const Text('Жиры'),    trailing: Text('${s.fatsTarget}')),
            ListTile(title: const Text('Вода'),    trailing: Text('${s.waterTargetMl} мл')),
            const Divider(),
            if (kIsWeb) const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Веб-версия'),
              subtitle: Text(
                'Системные нотификации и Apple Health работают только в нативной iOS-версии.',
              ),
            ),
            if (!kIsWeb) ListTile(
              leading: const Icon(Icons.notifications_active_outlined),
              title: const Text('Напоминания о спортпите'),
              subtitle: const Text('Ежедневно, по расписанию из плана'),
              trailing: FilledButton.tonal(
                onPressed: () async {
                  final svc = await ref.read(notificationsServiceProvider.future);
                  final ok = await svc.requestPermission();
                  if (!ok) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Разрешение на уведомления отклонено'),
                      ));
                    }
                    return;
                  }
                  await svc.rescheduleAll();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Напоминания запланированы'),
                    ));
                  }
                },
                child: const Text('Включить'),
              ),
            ),
            if (!kIsWeb) ListTile(
              leading: const Icon(Icons.favorite_outline),
              title: const Text('Apple Health'),
              subtitle: const Text('Вес, шаги, сон'),
              trailing: FilledButton.tonal(
                onPressed: () async {
                  final svc = await ref.read(healthServiceProvider.future);
                  final ok = await svc.requestPermissions();
                  if (!context.mounted) return;
                  if (!ok) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Доступ к Apple Health не дан'),
                    ));
                    return;
                  }
                  await svc.syncBodyWeights();
                  ref.invalidate(healthSummaryProvider);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Apple Health подключён'),
                  ));
                },
                child: const Text('Подключить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
