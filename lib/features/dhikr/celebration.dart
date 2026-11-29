import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// Hedefe ulaşıldığında gösterilen kısa kutlama: konfeti ve mesaj.
///
/// Tek bir AnimationController ve CustomPainter kullanır; parçacıklar
/// önceden oluşturulur, her karede yalnızca boyanır. RepaintBoundary ile
/// ekranın geri kalanı yeniden çizilmez.
class CelebrationLayer extends StatefulWidget {
  const CelebrationLayer({super.key});

  @override
  State<CelebrationLayer> createState() => CelebrationLayerState();
}

class CelebrationLayerState extends State<CelebrationLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  List<_Particle> _particles = const [];
  String _message = '';
  final _rnd = Random();

  /// Kutlamayı başlatır ve bitince tamamlanır.
  Future<void> play(String message) async {
    setState(() {
      _message = message;
      _particles = List.generate(70, (_) => _Particle.random(_rnd));
    });
    await _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final t = _c.value;
            if (!_c.isAnimating && (t == 0 || t == 1)) return const SizedBox.expand();
            // Mesaj hızlıca belirir, sonunda yavaşça kaybolur.
            final opacity = t < 0.15 ? t / 0.15 : (t > 0.75 ? (1 - t) / 0.25 : 1.0);
            final scale = Curves.elasticOut.transform((t / 0.45).clamp(0.0, 1.0));
            return Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(painter: _ConfettiPainter(_particles, t, [
                  scheme.primary,
                  scheme.secondary,
                  scheme.tertiary,
                  const Color(0xFFC9A227),
                ])),
                Center(
                  child: Opacity(
                    opacity: opacity.clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: 0.6 + 0.4 * scale,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: const [BoxShadow(blurRadius: 24, color: Color(0x33000000))],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.auto_awesome, size: 40, color: scheme.onPrimaryContainer),
                            const SizedBox(height: 8),
                            Text(
                              _message,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: scheme.onPrimaryContainer,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Particle {
  _Particle(this.angle, this.speed, this.size, this.spin, this.colorIndex);
  factory _Particle.random(Random r) => _Particle(
        -pi / 2 + (r.nextDouble() - 0.5) * pi * 1.1,
        0.55 + r.nextDouble() * 0.6,
        5 + r.nextDouble() * 6,
        (r.nextDouble() - 0.5) * 12,
        r.nextInt(4),
      );
  final double angle, speed, size, spin;
  final int colorIndex;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.particles, this.t, this.colors);
  final List<_Particle> particles;
  final double t;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width / 2, size.height * 0.62);
    final dist = size.shortestSide;
    final fade = t > 0.7 ? (1 - t) / 0.3 : 1.0;
    final paint = Paint();
    for (final p in particles) {
      final travel = Curves.easeOutCubic.transform(t) * p.speed * dist;
      final gravity = 0.9 * dist * t * t;
      final pos = origin + Offset(cos(p.angle) * travel, sin(p.angle) * travel + gravity);
      paint.color = colors[p.colorIndex].withValues(alpha: fade.clamp(0.0, 1.0));
      canvas
        ..save()
        ..translate(pos.dx, pos.dy)
        ..rotate(p.spin * t)
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.55),
            const Radius.circular(1.5),
          ),
          paint,
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.t != t;
}
