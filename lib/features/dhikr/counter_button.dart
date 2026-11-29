import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Ekranın altında sabit duran, ilerleme halkalı büyük zikir tuşu.
/// Sadece [count] değiştiğinde kendi alanını yeniden çizer.
class CounterButton extends StatefulWidget {
  const CounterButton({
    super.key,
    required this.count,
    required this.target,
    required this.onTap,
  });

  final ValueListenable<int> count;
  final int target;
  final VoidCallback onTap;

  @override
  State<CounterButton> createState() => _CounterButtonState();
}

class _CounterButtonState extends State<CounterButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: 'Zikir çek',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.93 : 1,
          duration: const Duration(milliseconds: 90),
          curve: Curves.easeOut,
          child: RepaintBoundary(
            child: SizedBox.square(
              dimension: 168,
              child: ValueListenableBuilder<int>(
                valueListenable: widget.count,
                builder: (context, value, _) {
                  final progress = widget.target == 0 ? 0.0 : value / widget.target;
                  final done = value >= widget.target;
                  return TweenAnimationBuilder<double>(
                    tween: Tween(end: progress.clamp(0.0, 1.0)),
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    builder: (context, p, child) => CustomPaint(
                      painter: _RingPainter(
                        progress: p,
                        track: scheme.surfaceContainerHighest,
                        fill: done ? scheme.secondary : scheme.primary,
                      ),
                      child: child,
                    ),
                    child: Center(
                      child: Container(
                        width: 138,
                        height: 138,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: done ? scheme.secondaryContainer : scheme.primary,
                        ),
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$value',
                              style: TextStyle(
                                fontSize: 44,
                                fontWeight: FontWeight.w700,
                                fontFeatures: const [FontFeature.tabularFigures()],
                                color: done ? scheme.onSecondaryContainer : scheme.onPrimary,
                              ),
                            ),
                            Text(
                              '/ ${widget.target}',
                              style: TextStyle(
                                fontSize: 14,
                                color: (done ? scheme.onSecondaryContainer : scheme.onPrimary)
                                    .withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress, required this.track, required this.fill});
  final double progress;
  final Color track;
  final Color fill;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 9.0;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track;
    canvas.drawArc(arcRect, 0, 2 * pi, false, base);
    if (progress > 0) {
      canvas.drawArc(
        arcRect,
        -pi / 2,
        2 * pi * progress,
        false,
        base
          ..color = fill
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.fill != fill || old.track != track;
}
