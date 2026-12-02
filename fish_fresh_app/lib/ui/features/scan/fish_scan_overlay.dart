import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Shown on top of the fish photo while it is being analysed: a glowing scan
/// line sweeps up and down the photo inside corner brackets, with a
/// "Scanning fish…" label.
class FishScanOverlay extends StatefulWidget {
  const FishScanOverlay({super.key});

  @override
  State<FishScanOverlay> createState() => _FishScanOverlayState();
}

class _FishScanOverlayState extends State<FishScanOverlay>
    with SingleTickerProviderStateMixin {
  static const Color _scan = AppTheme.accentCyan;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respect the system "reduce motion" setting: keep a still line.
    if (MediaQuery.of(context).disableAnimations) {
      _controller
        ..stop()
        ..value = 0.5;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Scanning fish',
      liveRegion: true,
      child: LayoutBuilder(
        builder: (context, box) {
          const inset = 18.0;
          const labelSpace = 64.0; // keep the line above the "Scanning fish…" pill
          final travel = (box.maxHeight - inset - labelSpace).clamp(0.0, double.infinity);
          return Stack(
            fit: StackFit.expand,
            children: [
              // Dim the photo slightly so the scan line stands out.
              ColoredBox(color: Colors.black.withValues(alpha: 0.28)),
              const Padding(
                padding: EdgeInsets.all(10),
                child: CustomPaint(painter: _CornerBracketsPainter(_scan)),
              ),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = Curves.easeInOut.transform(_controller.value);
                  final goingDown =
                      _controller.status != AnimationStatus.reverse;
                  return Positioned(
                    left: inset,
                    right: inset,
                    top: inset + t * travel - 36,
                    height: 40,
                    child: _ScanBeam(color: _scan, trailAbove: goingDown),
                  );
                },
              ),
              const Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: _ScanningLabel(color: _scan),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The glowing line plus a fading trail on the side it came from.
class _ScanBeam extends StatelessWidget {
  final Color color;
  final bool trailAbove;
  const _ScanBeam({required this.color, required this.trailAbove});

  @override
  Widget build(BuildContext context) {
    final trail = Expanded(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: trailAbove ? Alignment.topCenter : Alignment.bottomCenter,
            end: trailAbove ? Alignment.bottomCenter : Alignment.topCenter,
            colors: [color.withValues(alpha: 0), color.withValues(alpha: 0.35)],
          ),
        ),
      ),
    );
    final line = Container(
      height: 3,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.9), blurRadius: 12, spreadRadius: 1),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: trailAbove
          ? [trail, line, const SizedBox(height: 1)]
          : [const SizedBox(height: 1), line, trail],
    );
  }
}

class _ScanningLabel extends StatelessWidget {
  final Color color;
  const _ScanningLabel({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.set_meal, color: color, size: 18),
          const SizedBox(width: 8),
          const Text(
            'Scanning fish…',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _CornerBracketsPainter extends CustomPainter {
  final Color color;
  const _CornerBracketsPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const len = 26.0;
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(0, len)
      ..lineTo(0, 0)
      ..lineTo(len, 0)
      ..moveTo(w - len, 0)
      ..lineTo(w, 0)
      ..lineTo(w, len)
      ..moveTo(w, h - len)
      ..lineTo(w, h)
      ..lineTo(w - len, h)
      ..moveTo(len, h)
      ..lineTo(0, h)
      ..lineTo(0, h - len);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _CornerBracketsPainter old) => old.color != color;
}
