import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/fish_art.dart';

/// Opening screen: the Fish Fresh fish jumps out of the water and dives back
/// in, with splashes and ripples, on the brand gradient.
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2000),
  );
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.of(context).disableAnimations;
    if (_still) {
      _c.value = 0.43; // the fish at the top of its jump
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Semantics(
        label: 'Fish Fresh is loading',
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => CustomPaint(
            painter: _JumpPainter(_c.value),
            // full screen, so the scene is painted edge to edge
            child: SizedBox.expand(
              child: _Titles(
                progress: _c.lastElapsedDuration?.inMilliseconds ?? 2000,
                still: _still,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Titles extends StatelessWidget {
  final int progress; // ms since start, for the fade-in
  final bool still;
  const _Titles({required this.progress, required this.still});

  @override
  Widget build(BuildContext context) {
    final fade = still
        ? 1.0
        : Curves.easeOut.transform((progress / 700).clamp(0.0, 1.0));
    final dots = (progress ~/ 350) % 4;
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.11),
          Opacity(
            opacity: fade,
            child: Transform.translate(
              offset: Offset(0, 12 * (1 - fade)),
              child: Column(
                children: [
                  Text(
                    'Fish Fresh',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'AI fish species & freshness scanner',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          Opacity(
            opacity: fade,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < 3; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(
                          alpha: still || i < dots ? 0.95 : 0.35,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JumpPainter extends CustomPainter {
  final double t; // 0..1 loop
  _JumpPainter(this.t);

  // timeline (fractions of one loop)
  static const jumpStart = 0.06;
  static const jumpEnd = 0.80;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final rect = Offset.zero & size;
    final waterY = h * 0.66;
    final fishSize = math.min(w * 0.42, h * 0.26);
    final jumpH = h * 0.30;
    final x0 = w * 0.16, x1 = w * 0.84;

    // ---- sky ----
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [bgPink, bgViolet, bgBlue],
        ).createShader(rect),
    );
    canvas.drawCircle(
      Offset(w * 0.5, waterY - jumpH * 0.6),
      w * 0.55,
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                Colors.white.withValues(alpha: 0.22),
                Colors.white.withValues(alpha: 0),
              ],
            ).createShader(
              Rect.fromCircle(
                center: Offset(w * 0.5, waterY - jumpH * 0.6),
                radius: w * 0.55,
              ),
            ),
    );

    final phase = t * 2 * math.pi;
    Path wave(double amp, double len, double shift, double yOff) {
      final p = Path()..moveTo(0, h);
      for (var x = 0.0; x <= w + 1; x += 4) {
        p.lineTo(
          x,
          waterY + yOff + amp * math.sin(2 * math.pi * x / len + shift),
        );
      }
      return p
        ..lineTo(w, h)
        ..close();
    }

    // ---- back water ----
    canvas.drawPath(
      wave(7, w * 0.55, phase, -6),
      Paint()..color = const Color(0xFF6FA8FF).withValues(alpha: 0.45),
    );

    // ---- fish ----
    if (t >= jumpStart && t <= jumpEnd) {
      final u = (t - jumpStart) / (jumpEnd - jumpStart);
      final x = x0 + (x1 - x0) * u;
      final y = waterY + fishSize * 0.28 - math.sin(math.pi * u) * jumpH;
      final dx = x1 - x0;
      final dy = -math.pi * math.cos(math.pi * u) * jumpH;
      final angle = math.atan2(dy, dx);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(angle);
      canvas.scale(fishSize);
      canvas.translate(-0.52, -0.48);
      paintFish3D(canvas, shadow: false);
      canvas.restore();
    }

    // ---- front water (slightly see-through, so the fish shows under the surface) ----
    final front = wave(9, w * 0.42, -phase * 1.3, 4);
    canvas.drawPath(
      front,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF8FB8FF).withValues(alpha: 0.80),
            const Color(0xFF2B3FD9).withValues(alpha: 0.95),
          ],
        ).createShader(Rect.fromLTRB(0, waterY - 10, w, h)),
    );
    // surface highlight
    canvas.drawPath(
      wave(9, w * 0.42, -phase * 1.3, 4),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = Colors.white.withValues(alpha: 0.55),
    );

    // ---- rising bubbles ----
    final rnd = math.Random(7);
    for (var i = 0; i < 12; i++) {
      final bx = rnd.nextDouble() * w;
      final speed = 0.5 + rnd.nextDouble();
      final life = ((t * speed + rnd.nextDouble()) % 1.0);
      final by = h - life * (h - waterY - 18);
      canvas.drawCircle(
        Offset(bx + 6 * math.sin(life * 6 + i), by),
        2 + rnd.nextDouble() * 3,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = Colors.white.withValues(alpha: 0.5 * (1 - life)),
      );
    }

    // ---- splashes + ripples where the fish leaves / enters the water ----
    _splash(
      canvas,
      Offset(x0 + fishSize * 0.1, waterY),
      t - jumpStart,
      w,
      fishSize,
    );
    _splash(
      canvas,
      Offset(x1 - fishSize * 0.1, waterY),
      t - jumpEnd,
      w,
      fishSize,
    );
  }

  /// Ripples on the surface plus a crown of drops thrown out to both sides
  /// of the fish, falling back under gravity. [since] is in loop fractions.
  void _splash(Canvas canvas, Offset at, double since, double w, double fish) {
    if (since < 0) since += 1; // wrap around the loop
    const dur = 0.32; // of the 2 s loop
    if (since > dur) return;
    final k = since / dur; // 0..1
    final secs = since * 2.0; // real seconds since the splash
    // ripples
    for (var r = 0; r < 3; r++) {
      final kk = (k - r * 0.18).clamp(0.0, 1.0);
      if (kk <= 0) continue;
      canvas.drawOval(
        Rect.fromCenter(
          center: at,
          width: w * 0.42 * kk,
          height: w * 0.06 * kk,
        ),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..color = Colors.white.withValues(alpha: 0.75 * (1 - kk)),
      );
    }
    // drops: start beside the fish and fly outward
    final rnd = math.Random(at.dx.round());
    final g = w * 2.4;
    for (var i = 0; i < 16; i++) {
      final side = i.isEven ? -1.0 : 1.0;
      final start =
          at + Offset(side * fish * (0.18 + 0.22 * rnd.nextDouble()), 0);
      final vx = side * w * (0.12 + 0.30 * rnd.nextDouble());
      final vy = -w * (0.55 + 0.65 * rnd.nextDouble());
      final p = start + Offset(vx * secs, vy * secs + 0.5 * g * secs * secs);
      if (p.dy > at.dy + 6) continue; // fell back into the water
      final r = (4.5 - 2.2 * k) * (0.7 + 0.6 * rnd.nextDouble());
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: 0.95 * (1 - k * 0.8));
      // a short streak in the direction of travel, like a flying drop
      final vel = Offset(vx, vy + g * secs);
      final dir = vel / (vel.distance == 0 ? 1 : vel.distance);
      canvas.drawLine(
        p,
        p - dir * r * 2.2,
        Paint()
          ..color = paint.color.withValues(alpha: paint.color.a * 0.5)
          ..strokeWidth = r * 1.2
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawCircle(p, r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _JumpPainter old) => old.t != t;
}
