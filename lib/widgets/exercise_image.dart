import 'dart:async';
import 'package:flutter/material.dart';

/// Анимирует чередование двух кадров (start ↔ end) из ассетов
/// assets/exercises/{exerciseDbId}_0.jpg и {exerciseDbId}_1.jpg.
class ExerciseImage extends StatefulWidget {
  const ExerciseImage({
    super.key,
    required this.exerciseDbId,
    this.size = 56,
    this.borderRadius = 8,
    this.intervalMs = 700,
  });
  final String? exerciseDbId;
  final double size;
  final double borderRadius;
  final int intervalMs;

  @override
  State<ExerciseImage> createState() => _ExerciseImageState();
}

class _ExerciseImageState extends State<ExerciseImage> {
  bool _showSecond = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.exerciseDbId != null) {
      _timer = Timer.periodic(Duration(milliseconds: widget.intervalMs), (_) {
        if (mounted) setState(() => _showSecond = !_showSecond);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.exerciseDbId == null) return _placeholder(context);
    final frame = _showSecond ? 1 : 0;
    final asset = 'assets/exercises/${widget.exerciseDbId}_$frame.jpg';
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: Image.asset(
        asset,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => _placeholder(context),
      ),
    );
  }

  Widget _placeholder(BuildContext context) {
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: Icon(Icons.fitness_center, color: Theme.of(context).colorScheme.outline),
    );
  }
}
