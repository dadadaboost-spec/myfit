import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vibration/vibration.dart';

import '../../core/models/exercise.dart';
import '../../core/models/workout_day.dart';
import '../../core/models/workout_session.dart';
import '../../core/services/workout_service.dart';
import '../../widgets/exercise_image.dart';

class WorkoutDayScreen extends ConsumerStatefulWidget {
  const WorkoutDayScreen({super.key, required this.dayNum});
  final int dayNum;

  @override
  ConsumerState<WorkoutDayScreen> createState() => _WorkoutDayScreenState();
}

class _WorkoutDayScreenState extends ConsumerState<WorkoutDayScreen> {
  // Активный таймер отдыха (общий для всей сессии — реальный «один за раз»).
  Timer? _ticker;
  DateTime? _restEndsAt;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_restEndsAt != null && DateTime.now().isAfter(_restEndsAt!)) {
        _onRestFinished();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _onRestFinished() async {
    setState(() => _restEndsAt = null);
    final hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      Vibration.vibrate(pattern: [0, 250, 150, 250]);
    }
    HapticFeedback.heavyImpact();
  }

  void _startRest(int seconds) {
    setState(() => _restEndsAt = DateTime.now().add(Duration(seconds: seconds)));
  }

  void _cancelRest() {
    setState(() => _restEndsAt = null);
  }

  @override
  Widget build(BuildContext context) {
    final ctx = ref.watch(workoutContextProvider(widget.dayNum));
    return Scaffold(
      appBar: AppBar(
        title: ctx.when(
          loading: () => Text('День ${widget.dayNum}'),
          error: (_, __) => Text('День ${widget.dayNum}'),
          data: (c) => Text('${c.day.name} · версия ${c.version}'),
        ),
      ),
      body: ctx.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (c) => _buildBody(c),
      ),
    );
  }

  Widget _buildBody(WorkoutContext c) {
    final remaining = _restEndsAt?.difference(DateTime.now());
    return Column(
      children: [
        if (remaining != null && !remaining.isNegative)
          _RestBanner(remaining: remaining, onSkip: _cancelRest),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              _WarmupTile(warmup: c.day.warmup),
              const SizedBox(height: 8),
              ...c.day.blocks.asMap().entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ExerciseCard(
                  blockIndex: e.key,
                  block: e.value,
                  version: c.version,
                  session: c.session,
                  onLogged: (exerciseId, restSec) {
                    if (restSec > 0) _startRest(restSec);
                    ref.invalidate(workoutContextProvider(widget.dayNum));
                  },
                ),
              )),
            ],
          ),
        ),
      ],
    );
  }
}

class _RestBanner extends StatelessWidget {
  const _RestBanner({required this.remaining, required this.onSkip});
  final Duration remaining;
  final VoidCallback onSkip;

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.tertiaryContainer,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
          child: Row(
            children: [
              const Icon(Icons.timer),
              const SizedBox(width: 10),
              Text(
                'Отдых · ${_fmt(remaining)}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              const Spacer(),
              TextButton(onPressed: onSkip, child: const Text('Пропустить')),
            ],
          ),
        ),
      ),
    );
  }
}

class _WarmupTile extends StatelessWidget {
  const _WarmupTile({required this.warmup});
  final List<WarmupStep> warmup;
  @override
  Widget build(BuildContext context) {
    if (warmup.isEmpty) return const SizedBox.shrink();
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
      child: ExpansionTile(
        shape: const Border(),
        leading: const Icon(Icons.directions_run),
        title: const Text('Разминка'),
        subtitle: Text('${warmup.length} шагов'),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: warmup
            .map((w) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  leading: const Icon(Icons.check_circle_outline, size: 20),
                  title: Text(w.name),
                  subtitle: Text(w.purpose),
                  trailing: Text('${(w.durationSec / 60).round()} мин'),
                ))
            .toList(),
      ),
    );
  }
}

class _ExerciseCard extends ConsumerStatefulWidget {
  const _ExerciseCard({
    required this.blockIndex,
    required this.block,
    required this.version,
    required this.session,
    required this.onLogged,
  });
  final int blockIndex;
  final WorkoutBlock block;
  final String version;
  final WorkoutSession session;
  final void Function(String exerciseId, int restSec) onLogged;

  @override
  ConsumerState<_ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends ConsumerState<_ExerciseCard> {
  final _weightCtrl = TextEditingController();
  final _repsCtrl = TextEditingController();

  String get _exerciseId => widget.version == 'A'
      ? widget.block.versionAExerciseExternalId
      : widget.block.versionBExerciseExternalId;

  List<WorkoutSetLog> get _loggedSets => widget.session.sets
      .where((s) => s.exerciseExternalId == _exerciseId)
      .toList()
    ..sort((a, b) => a.setNumber.compareTo(b.setNumber));

  int get _nextSetNumber => _loggedSets.length + 1;

  @override
  void dispose() {
    _weightCtrl.dispose();
    _repsCtrl.dispose();
    super.dispose();
  }

  Future<void> _prefillFromLast() async {
    if (_weightCtrl.text.isNotEmpty || _repsCtrl.text.isNotEmpty) return;
    final svc = await ref.read(workoutServiceProvider.future);
    final last = await svc.lastSetFor(_exerciseId);
    if (last != null && mounted) {
      _weightCtrl.text = last.weight % 1 == 0 ? last.weight.toInt().toString() : last.weight.toString();
      _repsCtrl.text = last.reps.toString();
    }
  }

  Future<void> _logSet() async {
    final w = double.tryParse(_weightCtrl.text.replaceAll(',', '.'));
    final r = int.tryParse(_repsCtrl.text);
    if (w == null || r == null || r <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введи вес и повторения')),
      );
      return;
    }
    final svc = await ref.read(workoutServiceProvider.future);
    await svc.logSet(
      session: widget.session,
      exerciseExternalId: _exerciseId,
      setNumber: _nextSetNumber,
      weight: w,
      reps: r,
    );
    _repsCtrl.clear();
    widget.onLogged(_exerciseId, widget.block.restSec);
  }

  @override
  Widget build(BuildContext context) {
    final ex = ref.watch(_exerciseProvider(_exerciseId));
    final cs = Theme.of(context).colorScheme;
    final allDone = _loggedSets.length >= widget.block.sets;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ex.maybeWhen(
                  data: (e) => ExerciseImage(exerciseDbId: e?.exerciseDbId, size: 52),
                  orElse: () => const ExerciseImage(exerciseDbId: null, size: 52),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ex.when(
                        loading: () => const Text('...'),
                        error: (_, __) => Text(_exerciseId),
                        data: (e) => Text(
                          e?.ru ?? _exerciseId,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(widget.block.role,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.outline)),
                    ],
                  ),
                ),
                Text('${widget.block.sets}×${widget.block.reps}',
                    style: TextStyle(color: cs.outline)),
              ],
            ),
            const SizedBox(height: 12),
            ..._loggedSets.map((s) => _LoggedSetRow(set: s)),
            if (!allDone) ...[
              const SizedBox(height: 8),
              _SetInputRow(
                setNumber: _nextSetNumber,
                weightCtrl: _weightCtrl,
                repsCtrl: _repsCtrl,
                onPrefill: _prefillFromLast,
                onLog: _logSet,
              ),
            ] else Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: cs.primary, size: 18),
                  const SizedBox(width: 6),
                  const Text('Все подходы выполнены'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final _exerciseProvider = FutureProvider.family<Exercise?, String>((ref, id) async {
  final svc = await ref.watch(workoutServiceProvider.future);
  return svc.exerciseById(id);
});

class _LoggedSetRow extends StatelessWidget {
  const _LoggedSetRow({required this.set});
  final WorkoutSetLog set;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(width: 36, child: Text('#${set.setNumber}', style: TextStyle(color: cs.outline))),
          Text(
            '${set.weight % 1 == 0 ? set.weight.toInt() : set.weight} кг',
            style: const TextStyle(fontFeatures: [FontFeature.tabularFigures()], fontWeight: FontWeight.w500),
          ),
          const SizedBox(width: 16),
          Text('× ${set.reps}', style: const TextStyle(fontFeatures: [FontFeature.tabularFigures()])),
          const Spacer(),
          Icon(Icons.check_circle, size: 16, color: cs.primary),
        ],
      ),
    );
  }
}

class _SetInputRow extends StatefulWidget {
  const _SetInputRow({
    required this.setNumber,
    required this.weightCtrl,
    required this.repsCtrl,
    required this.onPrefill,
    required this.onLog,
  });
  final int setNumber;
  final TextEditingController weightCtrl;
  final TextEditingController repsCtrl;
  final Future<void> Function() onPrefill;
  final VoidCallback onLog;

  @override
  State<_SetInputRow> createState() => _SetInputRowState();
}

class _SetInputRowState extends State<_SetInputRow> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.onPrefill());
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.fromLTRB(10, 6, 6, 6),
      child: Row(
        children: [
          SizedBox(width: 36, child: Text('#${widget.setNumber}', style: TextStyle(color: cs.outline))),
          Expanded(
            child: TextField(
              controller: widget.weightCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                hintText: 'кг',
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          const Text('×'),
          Expanded(
            child: TextField(
              controller: widget.repsCtrl,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                hintText: 'повт',
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          FilledButton.tonalIcon(
            onPressed: widget.onLog,
            icon: const Icon(Icons.check, size: 18),
            label: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
