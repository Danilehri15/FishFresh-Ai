import 'package:flutter/material.dart';

/// The glowing border around the fish. [box] goes from 0 to 1 over this
/// widget; it glides when the fish moves. [progress] (0 to 1) fills the
/// border while the app waits to scan by itself.
class FishBorder extends StatelessWidget {
  final Rect box;
  final double progress;
  final Color color;
  final String? label;
  const FishBorder({
    super.key,
    required this.box,
    this.progress = 0,
    this.color = const Color(0xFF2EE6B8),
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, size) => TweenAnimationBuilder<Rect?>(
          tween: RectTween(end: box),
          duration: still ? Duration.zero : const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          builder: (context, b, _) {
            final r = Rect.fromLTRB(
              b!.left * size.maxWidth,
              b.top * size.maxHeight,
              b.right * size.maxWidth,
              b.bottom * size.maxHeight,
            );
            return Stack(
              fit: StackFit.expand,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(end: progress),
                  duration: still
                      ? Duration.zero
                      : const Duration(milliseconds: 180),
                  builder: (context, p, _) =>
                      CustomPaint(painter: _BorderPainter(r, p, color)),
                ),
                if (label != null)
                  Positioned(
                    left: r.left.clamp(8.0, size.maxWidth),
                    top: r.top > 44 ? r.top - 38 : r.top + 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        label!,
                        style: const TextStyle(
                          color: Color(0xFF04231C),
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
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

class _BorderPainter extends CustomPainter {
  final Rect box;
  final double progress;
  final Color color;
  _BorderPainter(this.box, this.progress, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final shape = RRect.fromRectAndRadius(box, const Radius.circular(20));
    // everything around the fish gets a little darker
    canvas.drawPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(Offset.zero & size)
        ..addRRect(shape),
      Paint()..color = Colors.black.withValues(alpha: 0.32),
    );
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawRRect(
      shape,
      line
        ..strokeWidth = 9
        ..color = color.withValues(alpha: 0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawRRect(
      shape,
      line
        ..strokeWidth = 3
        ..color = color.withValues(alpha: progress > 0 ? 0.55 : 1)
        ..maskFilter = null,
    );
    if (progress > 0) {
      for (final m in (Path()..addRRect(shape)).computeMetrics()) {
        canvas.drawPath(
          m.extractPath(0, m.length * progress.clamp(0.0, 1.0)),
          line
            ..strokeWidth = 5
            ..color = Colors.white,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_BorderPainter old) =>
      old.box != box || old.progress != progress || old.color != color;
}
