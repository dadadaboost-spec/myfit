import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/services/progress_service.dart';

const _keyExercises = [
  ('bench_press', 'Жим лёжа'),
  ('barbell_squat', 'Присед'),
  ('deadlift', 'Становая'),
  ('military_press', 'Армейский жим'),
];

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  String _selectedExercise = _keyExercises.first.$1;

  @override
  Widget build(BuildContext context) {
    final oneRm = ref.watch(oneRmProvider(_selectedExercise));
    final weight = ref.watch(bodyWeightProvider);
    final volume = ref.watch(weeklyVolumeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Прогресс')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionHeader('1RM по упражнению (формула Эпли)'),
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 8),
            child: DropdownButton<String>(
              value: _selectedExercise,
              isExpanded: true,
              items: _keyExercises
                  .map((e) => DropdownMenuItem(value: e.$1, child: Text(e.$2)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedExercise = v!),
            ),
          ),
          oneRm.when(
            loading: () => const _ChartPlaceholder(),
            error: (e, _) => Text('$e'),
            data: (pts) => _LineChartCard(points: pts, unit: 'кг'),
          ),

          const SizedBox(height: 24),
          _SectionHeader('Вес тела'),
          const SizedBox(height: 8),
          weight.when(
            loading: () => const _ChartPlaceholder(),
            error: (e, _) => Text('$e'),
            data: (pts) => Column(
              children: [
                _LineChartCard(points: pts, unit: 'кг'),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Записать вес'),
                    onPressed: () => _showWeightDialog(context),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          _SectionHeader('Объём тренировок (тоннаж за неделю)'),
          const SizedBox(height: 8),
          volume.when(
            loading: () => const _ChartPlaceholder(),
            error: (e, _) => Text('$e'),
            data: (pts) => _LineChartCard(points: pts, unit: 'кг·повт'),
          ),
        ],
      ),
    );
  }

  Future<void> _showWeightDialog(BuildContext context) async {
    final ctrl = TextEditingController();
    final result = await showDialog<double>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Текущий вес'),
        content: TextField(
          controller: ctrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          autofocus: true,
          decoration: const InputDecoration(suffixText: 'кг'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(c).pop(), child: const Text('Отмена')),
          FilledButton(
            onPressed: () {
              final v = double.tryParse(ctrl.text.replaceAll(',', '.'));
              if (v == null) return;
              Navigator.of(c).pop(v);
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
    if (result != null) {
      final svc = await ref.read(progressServiceProvider.future);
      await svc.logBodyWeight(result);
      ref.invalidate(bodyWeightProvider);
    }
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);
  final String text;
  @override
  Widget build(BuildContext context) =>
      Text(text, style: Theme.of(context).textTheme.titleSmall);
}

class _ChartPlaceholder extends StatelessWidget {
  const _ChartPlaceholder();
  @override
  Widget build(BuildContext context) =>
      const SizedBox(height: 220, child: Center(child: CircularProgressIndicator()));
}

class _LineChartCard extends StatelessWidget {
  const _LineChartCard({required this.points, required this.unit});
  final List<DataPoint> points;
  final String unit;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return Card(
        child: SizedBox(
          height: 220,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Нет данных. Залогируй тренировки и/или вес.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Theme.of(context).colorScheme.outline),
              ),
            ),
          ),
        ),
      );
    }
    final cs = Theme.of(context).colorScheme;
    final spots = points.asMap().entries
        .map((e) => FlSpot(e.key.toDouble(), e.value.value))
        .toList();
    final ys = points.map((p) => p.value).toList();
    final minY = ys.reduce((a, b) => a < b ? a : b);
    final maxY = ys.reduce((a, b) => a > b ? a : b);
    final yPad = ((maxY - minY) * 0.15).clamp(1.0, double.infinity);

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
        child: SizedBox(
          height: 220,
          child: LineChart(LineChartData(
            minY: minY - yPad,
            maxY: maxY + yPad,
            gridData: const FlGridData(show: true, drawVerticalLine: false),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 36,
                  getTitlesWidget: (v, _) =>
                      Text(v.toStringAsFixed(0), style: Theme.of(context).textTheme.bodySmall),
                ),
              ),
              rightTitles: const AxisTitles(),
              topTitles: const AxisTitles(),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 28,
                  interval: (points.length / 4).clamp(1, 99).toDouble(),
                  getTitlesWidget: (v, _) {
                    final i = v.toInt();
                    if (i < 0 || i >= points.length) return const SizedBox();
                    return Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        DateFormat('dd.MM').format(points[i].date),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    );
                  },
                ),
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                color: cs.primary,
                isCurved: true,
                barWidth: 2.5,
                dotData: const FlDotData(show: true),
                belowBarData: BarAreaData(show: true, color: cs.primary.withValues(alpha: 0.1)),
              ),
            ],
          )),
        ),
      ),
    );
  }
}
