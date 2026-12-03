import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Shown on top of the fish photo while it is being analysed: a glowing
/// beam sweeps over a scanning grid, detection points sparkle where it
/// passes, sonar rings pulse from the centre, the corner brackets breathe,
/// and a status pill walks through the analysis steps.
class FishScanOverlay extends StatefulWidget {
  const FishScanOverlay({super.key});

  @override
  State<FishScanOverlay> createState() => _FishScanOverlayState();
}

class _FishScanOverlayState extends State<FishScanOverlay>
    with SingleTickerProviderStateMixin {
  static const Color _scan = Color(0xFF22D3EE); // cyan
  static const Color _scan2 = Color(0xFFA78BFA); // violet

  static const _steps = [
    (Icons.center_focus_strong_rounded, 'Detecting the fish…'),
    (Icons.set_meal_rounded, 'Identifying species…'),
    (Icons.water_drop_rounded, 'Checking freshness…'),
    (Icons.ac_unit_rounded, 'Estimating shelf life…'),
  ];

  // One loop = one beam sweep down and back up.
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respect the system "reduce motion" setting: a still frame.
    _still = MediaQuery.of(context).disableAnimations;
    if (_still) {
      _c
        ..stop()
        ..value = 0.25;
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
    return Semantics(
      label: 'Scanning fish',
      liveRegion: true,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final ms = _still ? 0 : (_c.lastElapsedDuration?.inMilliseconds ?? 0);
          final step = (ms ~/ 1300) % _steps.length;
          return Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(painter: _ScanPainter(_c.value, ms / 1000.0)),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, a) => FadeTransition(
                      opacity: a,
                      child: SlideTransition(
                        position: Tween(
                          begin: const Offset(0, 0.4),
                          end: Offset.zero,
                        ).animate(a),
                        child: child,
                      ),
                    ),
                    child: _StatusPill(
                      key: ValueKey(step),
                      icon: _steps[step].$1,
                      text: _steps[step].$2,
                      step: step,
                      total: _steps.length,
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

class _StatusPill extends StatelessWidget {
  final IconData icon;
  final String text;
  final int step;
  final int total;
  const _StatusPill({
    super.key,
    required this.icon,
    required this.text,
    required this.step,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 14, 8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.62),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: _FishScanOverlayState._scan.withValues(alpha: 0.7),
        ),
        boxShadow: [
          BoxShadow(
            color: _FishScanOverlayState._scan.withValues(alpha: 0.35),
            blurRadius: 14,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _FishScanOverlayState._scan, size: 18),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 10),
          for (var i = 0; i < total; i++)
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(left: 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i <= step
                    ? _FishScanOverlayState._scan
                    : Colors.white.withValues(alpha: 0.3),
              ),
            ),
        ],
      ),
    );
  }
}

class _ScanPainter extends CustomPainter {
  final double t; // 0..1 loop (beam down then up)
  final double secs; // seconds running, for the slower pulses
  _ScanPainter(this.t, this.secs);

  static const cyan = _FishScanOverlayState._scan;
  static const violet = _FishScanOverlayState._scan2;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    const inset = 14.0;
    const bottomSpace = 58.0; // keep the beam above the status pill
    final top = inset, bottom = h - bottomSpace;
    final area = Rect.fromLTRB(inset, top, w - inset, bottom);

    // dim the photo a little so the effects stand out
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF020617).withValues(alpha: 0.32),
    );

    // beam position: smooth down-and-up
    final tri = t < 0.5 ? t * 2 : 2 - t * 2;
    final eased = Curves.easeInOutSine.transform(tri);
    final beamY = area.top + eased * area.height;
    final goingDown = t < 0.5;

    // ---- grid, brighter near the beam ----
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(area, const Radius.circular(10)));
    const step = 22.0;
    for (var y = area.top; y <= area.bottom; y += step) {
      final near = (1 - ((y - beamY).abs() / (area.height * 0.35))).clamp(
        0.0,
        1.0,
      );
      canvas.drawLine(
        Offset(area.left, y),
        Offset(area.right, y),
        Paint()
          ..color = cyan.withValues(alpha: 0.06 + 0.22 * near)
          ..strokeWidth = 1,
      );
    }
    for (var x = area.left; x <= area.right; x += step) {
      canvas.drawLine(
        Offset(x, area.top),
        Offset(x, area.bottom),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              cyan.withValues(alpha: 0.04),
              cyan.withValues(alpha: 0.20),
              cyan.withValues(alpha: 0.04),
            ],
            stops: [0, ((beamY - area.top) / area.height).clamp(0.01, 0.99), 1],
          ).createShader(area)
          ..strokeWidth = 1,
      );
    }

    // ---- sonar rings from the centre ----
    final c = area.center;
    final maxR = math.min(area.width, area.height) * 0.55;
    for (var i = 0; i < 3; i++) {
      final k = ((secs / 2.2) + i / 3) % 1.0;
      canvas.drawCircle(
        c,
        maxR * k,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = violet.withValues(alpha: 0.45 * (1 - k)),
      );
    }

    // ---- detection points sparkle as the beam crosses them ----
    final rnd = math.Random(11);
    for (var i = 0; i < 26; i++) {
      final p = Offset(
        area.left + area.width * (0.12 + 0.76 * rnd.nextDouble()),
        area.top + area.height * (0.10 + 0.80 * rnd.nextDouble()),
      );
      final d = (p.dy - beamY).abs();
      final glow = (1 - d / 26).clamp(0.0, 1.0);
      if (glow <= 0) continue;
      canvas.drawCircle(
        p,
        2 + 4 * glow,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.9 * glow)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
      );
      canvas.drawCircle(p, 1.6, Paint()..color = cyan.withValues(alpha: glow));
    }

    // ---- beam + trail ----
    const trailLen = 70.0;
    final trailRect = goingDown
        ? Rect.fromLTRB(area.left, beamY - trailLen, area.right, beamY)
        : Rect.fromLTRB(area.left, beamY, area.right, beamY + trailLen);
    canvas.drawRect(
      trailRect,
      Paint()
        ..shader = LinearGradient(
          begin: goingDown ? Alignment.topCenter : Alignment.bottomCenter,
          end: goingDown ? Alignment.bottomCenter : Alignment.topCenter,
          colors: [cyan.withValues(alpha: 0), cyan.withValues(alpha: 0.30)],
        ).createShader(trailRect),
    );
    canvas.restore();

    final beam = Rect.fromLTRB(area.left, beamY - 1.5, area.right, beamY + 1.5);
    canvas.drawRect(
      beam.inflate(6),
      Paint()
        ..color = cyan.withValues(alpha: 0.55)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(beam, const Radius.circular(2)),
      Paint()
        ..shader = LinearGradient(
          colors: [
            cyan.withValues(alpha: 0.2),
            Colors.white,
            cyan.withValues(alpha: 0.2),
          ],
        ).createShader(beam),
    );

    // ---- breathing corner brackets ----
    final pulse = 0.65 + 0.35 * math.sin(secs * 4);
    final len = 26.0 + 4 * pulse;
    final r = Rect.fromLTRB(inset - 4, top - 4, w - inset + 4, bottom + 4);
    final path = Path()
      ..moveTo(r.left, r.top + len)
      ..lineTo(r.left, r.top + 8)
      ..quadraticBezierTo(r.left, r.top, r.left + 8, r.top)
      ..lineTo(r.left + len, r.top)
      ..moveTo(r.right - len, r.top)
      ..lineTo(r.right - 8, r.top)
      ..quadraticBezierTo(r.right, r.top, r.right, r.top + 8)
      ..lineTo(r.right, r.top + len)
      ..moveTo(r.right, r.bottom - len)
      ..lineTo(r.right, r.bottom - 8)
      ..quadraticBezierTo(r.right, r.bottom, r.right - 8, r.bottom)
      ..lineTo(r.right - len, r.bottom)
      ..moveTo(r.left + len, r.bottom)
      ..lineTo(r.left + 8, r.bottom)
      ..quadraticBezierTo(r.left, r.bottom, r.left, r.bottom - 8)
      ..lineTo(r.left, r.bottom - len);
    canvas.drawPath(
      path,
      Paint()
        ..color = cyan.withValues(alpha: 0.5 * pulse)
        ..strokeWidth = 7
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.85)
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ScanPainter old) =>
      old.t != t || old.secs != secs;
}
