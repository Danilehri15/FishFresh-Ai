import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'theme.dart';

/// Move and zoom, but no turning: a turned map tilts every label.
const mapGestures = InteractionOptions(
  flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
);

/// OpenStreetMap in calm colours, so what we draw on top stands out. In dark
/// mode light and dark are swapped but water stays blue and parks green (the
/// package's own dark filter turns the whole map purple).
class CalmTiles extends StatelessWidget {
  const CalmTiles({super.key});

  /// new colour = keep x colour + light x its brightness + (r, g, b)
  static ColorFilter _tone(
    double keep,
    double light,
    double r,
    double g,
    double b,
  ) {
    final lr = light * 0.2126, lg = light * 0.7152, lb = light * 0.0722;
    return ColorFilter.matrix([
      ...[keep + lr, lg, lb, 0, r],
      ...[lr, keep + lg, lb, 0, g],
      ...[lr, lg, keep + lb, 0, b],
      ...[0, 0, 0, 1, 0],
    ]);
  }

  static final _light = _tone(0.42, 0.58, 3, 4, 4);
  static final _dark = _tone(0.35, -1.15, 215, 224, 224);

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: ColorFiltered(
      colorFilter: context.isDark ? _dark : _light,
      child: TileLayer(
        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
        userAgentPackageName: 'com.example.fish_fresh_app',
      ),
    ),
  );
}

/// OpenStreetMap asks for this line on every map.
class MapCredit extends StatelessWidget {
  final Alignment alignment;
  const MapCredit({super.key, this.alignment = Alignment.bottomRight});

  @override
  Widget build(BuildContext context) => Align(
    alignment: alignment,
    child: Container(
      margin: const EdgeInsets.all(6),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: context.surfaceColor.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '© OpenStreetMap',
        style: TextStyle(fontSize: 10, color: context.mutedText),
      ),
    ),
  );
}
