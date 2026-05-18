import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vibration/vibration.dart';

import '../../core/db/isar_provider.dart';
import '../../core/db/isar_query_ext.dart';
import '../../core/models/menu_block.dart';
import '../../core/services/cooking_service.dart';

enum _StepStatus { idle, running, finished }

class _StepState {
  _StepState({this.endsAt, this.status = _StepStatus.idle});
  DateTime? endsAt;
  _StepStatus status;
}

final _menuBlockProvider = FutureProvider.family<MenuBlock?, String>((ref, blockId) async {
  final isar = await ref.watch(isarProvider.future);
  return isar.menuBlocks.filter().externalIdEqualTo(blockId).findFirstAny();
});

class CookingWizardScreen extends ConsumerStatefulWidget {
  const CookingWizardScreen({super.key, required this.blockExternalId});
  final String blockExternalId;

  @override
  ConsumerState<CookingWizardScreen> createState() => _CookingWizardScreenState();
}

class _CookingWizardScreenState extends ConsumerState<CookingWizardScreen> {
  Timer? _ticker;
  final Map<int, _StepState> _steps = {};

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      // Триггерим перерисовку + проверяем окончания
      bool anyFinished = false;
      for (final entry in _steps.entries) {
        if (entry.value.status == _StepStatus.running &&
            entry.value.endsAt != null &&
            DateTime.now().isAfter(entry.value.endsAt!)) {
          entry.value.status = _StepStatus.finished;
          entry.value.endsAt = null;
          anyFinished = true;
        }
      }
      if (anyFinished) {
        _onStepFinished();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _onStepFinished() async {
    final hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      Vibration.vibrate(pattern: [0, 300, 150, 300]);
    }
  }

  void _startTimer(int index, int seconds) {
    setState(() {
      _steps[index] = _StepState(
        endsAt: DateTime.now().add(Duration(seconds: seconds)),
        status: _StepStatus.running,
      );
    });
  }

  void _markDone(int index) {
    setState(() {
      _steps[index] = _StepState(status: _StepStatus.finished);
    });
  }

  void _reset(int index) {
    setState(() {
      _steps[index] = _StepState();
    });
  }

  Future<void> _finishCooking(MenuBlock block) async {
    final svc = await ref.read(cookingServiceProvider.future);
    await svc.finishCooking(block: block);
    ref.invalidate(activeStocksProvider);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Готовка завершена. Контейнеры добавлены в холодильник.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final block = ref.watch(_menuBlockProvider(widget.blockExternalId));
    return Scaffold(
      appBar: AppBar(title: const Text('Готовка')),
      body: block.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (b) {
          if (b == null) return const Center(child: Text('Блок не найден'));
          final allDone = b.cookSteps.isEmpty
              ? false
              : b.cookSteps.asMap().entries
                  .every((e) => (_steps[e.key]?.status ?? _StepStatus.idle) == _StepStatus.finished);
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(b.name, style: Theme.of(context).textTheme.titleLarge),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${b.cookSteps.length} шагов · готовка на ${b.days} дн',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: b.cookSteps.asMap().entries.map((e) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _StepCard(
                        index: e.key,
                        step: e.value,
                        state: _steps[e.key] ?? _StepState(),
                        onStart: () => _startTimer(e.key, e.value.timerSec!),
                        onMarkDone: () => _markDone(e.key),
                        onReset: () => _reset(e.key),
                      ),
                    );
                  }).toList(),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: FilledButton.icon(
                    onPressed: allDone ? () => _finishCooking(b) : null,
                    icon: const Icon(Icons.check),
                    label: const Text('Готовка завершена'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.index,
    required this.step,
    required this.state,
    required this.onStart,
    required this.onMarkDone,
    required this.onReset,
  });
  final int index;
  final CookStep step;
  final _StepState state;
  final VoidCallback onStart;
  final VoidCallback onMarkDone;
  final VoidCallback onReset;

  String _formatRemaining(Duration r) {
    final m = r.inMinutes.remainder(60);
    final s = r.inSeconds.remainder(60).toString().padLeft(2, '0');
    final h = r.inHours;
    return h > 0 ? '$h:${m.toString().padLeft(2, "0")}:$s' : '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isRunning = state.status == _StepStatus.running;
    final isFinished = state.status == _StepStatus.finished;

    Duration? remaining;
    if (isRunning && state.endsAt != null) {
      remaining = state.endsAt!.difference(DateTime.now());
      if (remaining.isNegative) remaining = Duration.zero;
    }

    return Card(
      color: isFinished
          ? cs.primaryContainer.withValues(alpha: 0.4)
          : isRunning
              ? cs.tertiaryContainer.withValues(alpha: 0.4)
              : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: isFinished
                      ? cs.primary
                      : (isRunning ? cs.tertiary : cs.surfaceContainerHighest),
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      color: isFinished || isRunning ? cs.onPrimary : cs.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(step.text, style: Theme.of(context).textTheme.bodyMedium),
                ),
              ],
            ),
            if (step.warning != null) Padding(
              padding: const EdgeInsets.only(top: 6, left: 40),
              child: Row(
                children: [
                  Icon(Icons.warning_amber, size: 16, color: cs.error),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(step.warning!,
                        style: TextStyle(color: cs.error, fontSize: 12)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 40),
              child: _buildControls(context, remaining),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControls(BuildContext context, Duration? remaining) {
    if (state.status == _StepStatus.finished) {
      return Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 6),
          const Text('Готово'),
          const Spacer(),
          TextButton(onPressed: onReset, child: const Text('Сброс')),
        ],
      );
    }
    if (state.status == _StepStatus.running && remaining != null) {
      return Row(
        children: [
          Icon(Icons.timer_outlined, color: Theme.of(context).colorScheme.tertiary),
          const SizedBox(width: 8),
          Text(_formatRemaining(remaining),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontFeatures: [FontFeature.tabularFigures()],
                fontSize: 18,
              )),
          const Spacer(),
          TextButton(onPressed: onMarkDone, child: const Text('Готово сейчас')),
        ],
      );
    }
    // idle
    return Row(
      children: [
        if (step.timerSec != null) ...[
          FilledButton.tonalIcon(
            onPressed: onStart,
            icon: const Icon(Icons.play_arrow, size: 18),
            label: Text('Таймер ${_minutesLabel(step.timerSec!)}'),
          ),
          const SizedBox(width: 8),
        ],
        OutlinedButton(onPressed: onMarkDone, child: const Text('Готово')),
      ],
    );
  }

  String _minutesLabel(int seconds) {
    final m = (seconds / 60).round();
    return '$m мин';
  }
}
