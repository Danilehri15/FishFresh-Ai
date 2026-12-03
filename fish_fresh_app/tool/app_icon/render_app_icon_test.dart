// Fish Fresh app icon. Renders the 1024 px masters into assets/branding/.
// Regenerate after changing the design (run from fish_fresh_app/):
//   flutter test tool/app_icon/render_app_icon_test.dart
//   python tool/app_icon/make_icons.py .   (needs Pillow; writes every platform size)
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fish_fresh_app/ui/core/fish_art.dart';

/// A shaded ("3D") fish facing right, with a glossy check badge.
/// [scale] = share of the canvas the logo spans; [background] draws the
/// gradient; [corner] rounds the square (0 = full bleed, 0.5 = circle).
class LogoPainter extends CustomPainter {
  final double scale;
  final bool background;
  final double corner;
  final bool backgroundOnly;
  final bool check; // the green check mark
  final bool shadow; // the soft shadow under the fish

  LogoPainter({
    required this.scale,
    this.background = true,
    this.corner = 0,
    this.backgroundOnly = false,
    this.check = true,
    this.shadow = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final rect = Offset.zero & size;
    if (background) {
      final rr = RRect.fromRectAndRadius(rect, Radius.circular(s * corner));
      canvas.drawRRect(
        rr,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [bgPink, bgViolet, bgBlue],
            stops: [0.0, 0.5, 1.0],
          ).createShader(rect),
      );
      canvas.save();
      canvas.clipRRect(rr);
      // soft glow behind the fish + a light sheen in the top-left
      canvas.drawCircle(
        Offset(s * 0.5, s * 0.47),
        s * 0.42,
        Paint()
          ..shader =
              RadialGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.30),
                  Colors.white.withValues(alpha: 0.0),
                ],
              ).createShader(
                Rect.fromCircle(
                  center: Offset(s * 0.5, s * 0.47),
                  radius: s * 0.42,
                ),
              ),
      );
      canvas.drawCircle(
        Offset(s * 0.12, s * 0.08),
        s * 0.45,
        Paint()
          ..shader =
              RadialGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.22),
                  Colors.white.withValues(alpha: 0.0),
                ],
              ).createShader(
                Rect.fromCircle(
                  center: Offset(s * 0.12, s * 0.08),
                  radius: s * 0.45,
                ),
              ),
      );
      canvas.restore();
    }
    if (backgroundOnly) return;

    canvas.save();
    final box = s * scale;
    canvas.translate((s - box) / 2, (s - box) / 2);
    canvas.scale(box);
    paintFish3D(canvas, shadow: shadow);
    if (check) paintCheck(canvas);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// One part of the fish (no background), placed exactly like
/// LogoPainter(scale: 0.98), so the parts stack back into the whole fish.
class FishLayerPainter extends CustomPainter {
  final bool tail, body, mouth, eye;
  FishLayerPainter({
    this.tail = false,
    this.body = false,
    this.mouth = false,
    this.eye = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final box = s * 0.98;
    canvas.translate((s - box) / 2, (s - box) / 2);
    canvas.scale(box);
    paintFish3D(
      canvas,
      shadow: false,
      tail: tail,
      body: body,
      mouth: mouth,
      eye: eye,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

Future<void> save(
  WidgetTester tester,
  String name,
  CustomPainter painter,
) async {
  final key = GlobalKey();
  await tester.pumpWidget(
    Center(
      child: RepaintBoundary(
        key: key,
        child: SizedBox(
          width: 1024,
          height: 1024,
          child: CustomPaint(painter: painter),
        ),
      ),
    ),
  );
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 1);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final f = File('assets/branding/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('render icon masters', (tester) async {
    tester.view.physicalSize = const Size(1024, 1024);
    tester.view.devicePixelRatio = 1;
    // circle, fish filling most of it (Android legacy, web, favicon, Windows, macOS)
    await save(tester, 'icon_round', LogoPainter(scale: 0.80, corner: 0.5));
    // full-bleed square (iOS masks it to its own rounded square)
    await save(tester, 'icon_full', LogoPainter(scale: 0.76));
    // maskable web icon: logo inside the 80% safe-zone circle
    await save(tester, 'icon_maskable', LogoPainter(scale: 0.74));
    // Android adaptive icon (launcher crops it, usually to a circle):
    // foreground sized so the fish sits close to the circle edge
    await save(
      tester,
      'adaptive_foreground',
      LogoPainter(scale: 0.62, background: false),
    );
    await save(
      tester,
      'adaptive_background',
      LogoPainter(scale: 0.62, backgroundOnly: true),
    );
    // just the fish (no circle, no check): loading screens
    await save(
      tester,
      'fish_only',
      LogoPainter(scale: 0.98, background: false, check: false, shadow: false),
    );
    // the same fish with its soft ground shadow (Android launch screen)
    await save(
      tester,
      'fish_only_shadow',
      LogoPainter(scale: 0.98, background: false, check: false),
    );
    // parts for the animated loading screen (tail wags, eye blinks, mouth moves)
    await save(tester, 'layer_tail', FishLayerPainter(tail: true));
    await save(tester, 'layer_body', FishLayerPainter(body: true));
    await save(tester, 'layer_eye', FishLayerPainter(eye: true));
    await save(tester, 'layer_mouth', FishLayerPainter(mouth: true));
  });
}
