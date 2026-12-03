// The Fish Fresh fish: a shaded ("3D") fish facing right, drawn in a unit
// box (0..1). Used by the app icon (tool/app_icon), the splash screen and
// anything else that shows the logo fish. Scale the canvas before calling.
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

// Brand background: pink -> violet -> blue.
const bgPink = Color(0xFFFF5FA2);
const bgViolet = Color(0xFF9D5CF6);
const bgBlue = Color(0xFF3B5BFE);

// Fish: glossy silver-blue with deep-navy shading.
const fishLight = Color(0xFFFFFFFF);
const fishMid = Color(0xFFD6E6FF);
const fishShade = Color(0xFF7D9FE8);
const fishDeep = Color(0xFF2E3F8F);

List<double> _even(int n) => [for (var i = 0; i < n; i++) i / (n - 1)];

Shader linShader(
  Offset a,
  Offset b,
  List<Color> colors, [
  List<double>? stops,
]) => ui.Gradient.linear(a, b, colors, stops ?? _even(colors.length));

Shader radShader(
  Offset c,
  double r,
  List<Color> colors, [
  List<double>? stops,
]) => ui.Gradient.radial(c, r, colors, stops ?? _even(colors.length));

/// Draws the fish in the unit box. [shadow] adds the soft ground shadow.
/// [tail], [body], [mouth] and [eye] pick which parts to draw (all by
/// default), so the loading screen can animate them as separate layers.
void paintFish3D(
  Canvas canvas, {
  bool shadow = true,
  bool tail = true,
  bool body = true,
  bool mouth = true,
  bool eye = true,
}) {
  final bodyPart = body, tailPart = tail;
  final bodyPath = Path()
    ..moveTo(0.93, 0.48)
    ..cubicTo(0.84, 0.20, 0.52, 0.15, 0.30, 0.40)
    ..quadraticBezierTo(0.25, 0.48, 0.30, 0.57)
    ..cubicTo(0.52, 0.81, 0.84, 0.76, 0.93, 0.48)
    ..close();
  final tailPath = Path()
    ..moveTo(0.34, 0.44)
    ..lineTo(0.08, 0.20)
    ..quadraticBezierTo(0.19, 0.49, 0.08, 0.77)
    ..lineTo(0.34, 0.54)
    ..close();
  final dorsal = Path()
    ..moveTo(0.72, 0.27)
    ..quadraticBezierTo(0.61, 0.10, 0.42, 0.12)
    ..quadraticBezierTo(0.49, 0.22, 0.40, 0.34)
    ..close();
  final anal = Path()
    ..moveTo(0.60, 0.70)
    ..quadraticBezierTo(0.52, 0.84, 0.40, 0.82)
    ..quadraticBezierTo(0.45, 0.74, 0.42, 0.64)
    ..close();

  // ground shadow
  if (shadow) {
    canvas.drawOval(
      Rect.fromCenter(
        center: const Offset(0.52, 0.93),
        width: 0.66,
        height: 0.07,
      ),
      Paint()
        ..color = const Color(0xFF1B1F5E).withValues(alpha: 0.38)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.025),
    );
  }

  // fins behind the body
  final finPaint = Paint()
    ..shader = linShader(const Offset(0.3, 0.1), const Offset(0.3, 0.85), [
      const Color(0xFFE8F0FF),
      const Color(0xFF9DB8F5),
      const Color(0xFF5E7FDA),
    ]);
  if (bodyPart) {
    canvas.drawPath(dorsal, finPaint);
    canvas.drawPath(anal, finPaint);
  }
  if (tailPart) {
    canvas.drawPath(
      tailPath,
      Paint()
        ..shader =
            linShader(const Offset(0.34, 0.48), const Offset(0.06, 0.48), [
              const Color(0xFFB9CCF7),
              const Color(0xFF6F8EE0),
              const Color(0xFF4561C9),
            ]),
    );
  }
  // fin rays
  final ray = Paint()
    ..color = Colors.white.withValues(alpha: 0.45)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 0.006
    ..strokeCap = StrokeCap.round;
  for (var i = 0; i < 5 && tailPart; i++) {
    final t = (i + 1) / 6;
    canvas.drawLine(
      const Offset(0.32, 0.49),
      Offset(0.12 + 0.02 * math.sin(t * math.pi), 0.24 + 0.50 * t),
      ray,
    );
  }
  for (var i = 0; i < 4 && bodyPart; i++) {
    final t = (i + 1) / 5;
    canvas.drawLine(
      Offset(0.44 + 0.24 * t, 0.30),
      Offset(0.45 + 0.13 * t, 0.15 + 0.04 * t),
      ray,
    );
  }

  if (bodyPart) {
    // body: vertical light-to-dark gradient = volume
    canvas.drawPath(
      bodyPath,
      Paint()
        ..shader = linShader(
          const Offset(0.6, 0.18),
          const Offset(0.6, 0.78),
          [fishLight, fishMid, fishShade, fishDeep],
          [0.0, 0.35, 0.75, 1.0],
        ),
    );
    canvas.save();
    canvas.clipPath(bodyPath);
    // shading toward the tail (the body curves away)
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 1, 1),
      Paint()
        ..shader = linShader(const Offset(0.26, 0.5), const Offset(0.62, 0.5), [
          fishDeep.withValues(alpha: 0.45),
          fishDeep.withValues(alpha: 0.0),
        ]),
    );
    // scales
    final scaleLight = Paint()
      ..color = Colors.white.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.006;
    final scaleDark = Paint()
      ..color = fishDeep.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.006;
    for (var row = 0; row < 8; row++) {
      final y = 0.27 + row * 0.06;
      for (var col = 0; col < 5; col++) {
        final x = 0.30 + col * 0.055 + (row.isOdd ? 0.027 : 0);
        if (x > 0.52) continue;
        final r = Rect.fromCircle(center: Offset(x, y), radius: 0.034);
        canvas.drawArc(
          r.shift(const Offset(0.004, 0.004)),
          -math.pi / 2,
          math.pi,
          false,
          scaleDark,
        );
        canvas.drawArc(r, -math.pi / 2, math.pi, false, scaleLight);
      }
    }
    // glossy highlight on the upper front
    canvas.drawOval(
      Rect.fromCenter(
        center: const Offset(0.66, 0.31),
        width: 0.40,
        height: 0.13,
      ),
      Paint()
        ..shader = radShader(const Offset(0.66, 0.30), 0.22, [
          Colors.white.withValues(alpha: 0.95),
          Colors.white.withValues(alpha: 0.0),
        ]),
    );
    // reflected light along the belly
    canvas.drawOval(
      Rect.fromCenter(
        center: const Offset(0.62, 0.70),
        width: 0.42,
        height: 0.05,
      ),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.01),
    );
    canvas.restore();
    // rim light
    canvas.drawPath(
      bodyPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.008
        ..shader = linShader(const Offset(0.6, 0.18), const Offset(0.6, 0.78), [
          Colors.white.withValues(alpha: 0.9),
          Colors.white.withValues(alpha: 0.0),
        ]),
    );

    // gill: dark groove + light edge (embossed)
    final gill = Rect.fromCircle(
      center: const Offset(0.50, 0.47),
      radius: 0.16,
    );
    canvas.drawArc(
      gill.shift(const Offset(0.006, 0.004)),
      -0.95,
      1.9,
      false,
      Paint()
        ..color = fishDeep.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.024
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawArc(
      gill,
      -0.95,
      1.9,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.010
        ..strokeCap = StrokeCap.round,
    );

    // pectoral fin on the side of the body
    final pectoral =
        Path() // swept back, slightly fanned
          ..moveTo(0.65, 0.56)
          ..cubicTo(0.60, 0.55, 0.52, 0.58, 0.46, 0.66)
          ..quadraticBezierTo(0.50, 0.68, 0.53, 0.67)
          ..quadraticBezierTo(0.61, 0.66, 0.66, 0.60)
          ..close();
    canvas.drawPath(
      pectoral,
      Paint()
        ..shader =
            linShader(const Offset(0.66, 0.57), const Offset(0.47, 0.67), [
              const Color(0xFFF7FAFF),
              const Color(0xFFA9C0F3),
              const Color(0xFF6E8EE0),
            ]),
    );
    for (var i = 0; i < 3; i++) {
      final t = (i + 1) / 4;
      canvas.drawLine(
        const Offset(0.645, 0.575),
        Offset(0.50 + 0.10 * t, 0.645 + 0.02 * t),
        Paint()
          ..color = Colors.white.withValues(alpha: 0.6)
          ..strokeWidth = 0.005
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  if (mouth) {
    // mouth
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(0.885, 0.535), radius: 0.03),
      2.2,
      1.2,
      false,
      Paint()
        ..color = fishDeep.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.009
        ..strokeCap = StrokeCap.round,
    );
  }

  if (eye) {
    // glossy eye
    const eyeAt = Offset(0.785, 0.425);
    canvas.drawCircle(eyeAt, 0.058, Paint()..color = Colors.white);
    canvas.drawCircle(
      eyeAt,
      0.046,
      Paint()
        ..shader = radShader(const Offset(0.775, 0.415), 0.05, [
          const Color(0xFF3D4E86),
          const Color(0xFF0A0F2C),
        ]),
    );
    canvas.drawCircle(
      const Offset(0.800, 0.408),
      0.016,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      const Offset(0.772, 0.445),
      0.007,
      Paint()..color = Colors.white.withValues(alpha: 0.7),
    );
  }
}

/// Dark green check mark (no badge background), with a thin white edge and
/// a soft shadow so it stays visible on the pink-blue background.
void paintCheck(Canvas canvas) {
  final check = Path()
    ..moveTo(0.69, 0.79)
    ..lineTo(0.765, 0.865)
    ..lineTo(0.905, 0.695);
  Paint stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  canvas.drawPath(
    check.shift(const Offset(0, 0.014)),
    stroke(const Color(0xFF0B1A3A).withValues(alpha: 0.35), 0.075)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.012),
  );
  canvas.drawPath(check, stroke(Colors.white, 0.082));
  canvas.drawPath(
    check,
    stroke(Colors.white, 0.058)
      ..shader = linShader(const Offset(0.7, 0.69), const Offset(0.9, 0.87), [
        const Color(0xFF2E9D4F),
        const Color(0xFF0D5A2A),
      ]),
  );
}
