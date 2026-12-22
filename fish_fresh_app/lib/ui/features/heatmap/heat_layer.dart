import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../data/models/heatmap_model.dart';
import '../../../data/models/market_models.dart';
import '../../core/ui_kit.dart';
import '../marketplace/market_widgets.dart' show goldColor;

/// The three heat levels: glow on the map, label colour and a sign, so the
/// meaning never depends on colour alone.
enum Heat {
  good('Good', Color(0xFF00C268), Color(0xFF0A8450), Icons.thumb_up_rounded),
  careful(
    'Careful',
    Color(0xFFFF9D0A),
    Color(0xFFFFB42B),
    Icons.visibility_rounded,
  ),
  avoid(
    'Avoid',
    Color(0xFFFF3527),
    Color(0xFFD42A1C),
    Icons.do_not_disturb_on_rounded,
  );

  final String label;
  final Color glow;
  final Color fill;
  final IconData icon;
  const Heat(this.label, this.glow, this.fill, this.icon);

  Color get ink => this == careful ? const Color(0xFF3A2400) : Colors.white;

  static Heat of(double score) => score >= 0.6
      ? good
      : score >= 0.4
      ? careful
      : avoid;
}

/// Things that would overlap at the current zoom share one label.
class MapGroup<T> {
  final List<T> items;
  final math.Point<double> _at;
  MapGroup(T first, this._at) : items = [first];

  static List<MapGroup<T>> of<T>(
    MapCamera camera,
    Iterable<T> all,
    LatLng Function(T) place,
    double gap,
  ) {
    final groups = <MapGroup<T>>[];
    for (final item in all) {
      final p = camera.project(place(item));
      final near = groups.where((g) => g._at.distanceTo(p) < gap);
      if (near.isEmpty) {
        groups.add(MapGroup(item, p));
      } else {
        near.first.items.add(item);
      }
    }
    return groups;
  }

  LatLng center(LatLng Function(T) place) {
    final points = items.map(place).toList();
    return LatLng(
      points.map((p) => p.latitude).reduce((a, b) => a + b) / points.length,
      points.map((p) => p.longitude).reduce((a, b) => a + b) / points.length,
    );
  }
}

LatLng marketPlace(MarketHeatmapPoint m) => LatLng(m.latitude, m.longitude);
LatLng shopPlace(MarketShop s) => LatLng(s.latitude, s.longitude);

/// Glowing spots with a soft pulse, a freshness label on each, and the shops.
class HeatLayer extends StatefulWidget {
  final List<MarketHeatmapPoint> markets;
  final List<MarketShop> shops;
  final LatLng? me;
  final ValueChanged<MarketHeatmapPoint> onMarket;
  final ValueChanged<MarketShop> onShop;

  /// A label that stands for several places was tapped.
  final ValueChanged<List<LatLng>> onGroup;

  const HeatLayer({
    super.key,
    required this.markets,
    required this.shops,
    required this.me,
    required this.onMarket,
    required this.onShop,
    required this.onGroup,
  });

  @override
  State<HeatLayer> createState() => _HeatLayerState();
}

class _HeatLayerState extends State<HeatLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // the pulse rests while another tab is open, or if motion is turned off
    if (Visibility.of(context) && !MediaQuery.of(context).disableAnimations) {
      if (!_pulse.isAnimating) _pulse.repeat();
    } else {
      _pulse.stop();
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final camera = MapCamera.of(context);
    final far = camera.zoom < 9;
    final busiest = [...widget.markets]
      ..sort((a, b) => b.totalScans.compareTo(a.totalScans));
    final spots = MapGroup.of(camera, busiest, marketPlace, 78);
    // a shop that would hide behind a label shows up when you zoom in
    final labels = [
      for (final s in spots) camera.project(s.center(marketPlace)),
    ];
    final shops = MapGroup.of(camera, widget.shops, shopPlace, 42).where((s) {
      final p = camera.project(s.center(shopPlace));
      return camera.zoom >= 15 ||
          labels.every((l) => (l.x - p.x).abs() > 66 || (l.y - p.y).abs() > 42);
    });

    return Stack(
      children: [
        MarkerLayer(
          markers: [for (final g in spots) _glow(g, far ? 0.85 : 1.15)],
        ),
        MarkerLayer(markers: [for (final g in spots) _ring(g)]),
        MarkerLayer(markers: [for (final g in shops) _shop(g, camera)]),
        if (widget.me case final me?) MarkerLayer(markers: [_you(me)]),
        MarkerLayer(markers: [for (final g in spots) _label(g, camera)]),
      ],
    );
  }

  /// More scans, bigger glow. Always the colour of its label.
  Marker _glow(MapGroup<MarketHeatmapPoint> g, double scale) {
    final color = Heat.of(_score(g)).glow;
    final scans = g.items.fold(0, (sum, m) => sum + m.totalScans);
    final size = (118 + 9 * math.sqrt(math.min(scans, 120))) * scale;
    return Marker(
      point: g.center(marketPlace),
      width: size,
      height: size,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                color.withValues(alpha: 0.9),
                color.withValues(alpha: 0.62),
                color.withValues(alpha: 0.26),
                color.withValues(alpha: 0),
              ],
              stops: const [0, 0.36, 0.7, 1],
            ),
          ),
        ),
      ),
    );
  }

  double _score(MapGroup<MarketHeatmapPoint> g) {
    var sum = 0.0, scans = 0;
    for (final m in g.items) {
      sum += m.avgFreshnessScore * math.max(1, m.totalScans);
      scans += math.max(1, m.totalScans);
    }
    return sum / scans;
  }

  Marker _ring(MapGroup<MarketHeatmapPoint> g) => Marker(
    point: g.center(marketPlace),
    width: 190,
    height: 190,
    child: IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(painter: _Pulse(_pulse, Heat.of(_score(g)).glow)),
      ),
    ),
  );

  Marker _label(MapGroup<MarketHeatmapPoint> g, MapCamera camera) {
    final one = g.items.length == 1;
    final score = _score(g);
    final heat = Heat.of(score);
    final percent = '${(score * 100).round()}%';
    final scans = g.items.fold(0, (sum, m) => sum + m.totalScans);
    return Marker(
      // a new scan makes the label pop in again
      key: ValueKey('${g.items.first.marketName}${g.items.length}/$scans'),
      point: g.center(marketPlace),
      width: 118,
      height: 56,
      child: _PopIn(
        child: PressScale(
          semanticLabel: one
              ? '${g.items.first.title}, $percent fresh, ${heat.label}'
              : '${g.items.length} markets, $percent fresh, ${heat.label}',
          onTap: () => one || camera.zoom >= 15
              ? widget.onMarket(g.items.first)
              : widget.onGroup(g.items.map(marketPlace).toList()),
          child: Center(
            child: Container(
              padding: const EdgeInsets.fromLTRB(10, 5, 13, 5),
              decoration: BoxDecoration(
                color: heat.fill,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: heat.glow.withValues(alpha: 0.7),
                    blurRadius: 18,
                    spreadRadius: 2,
                  ),
                  const BoxShadow(
                    color: Color(0x55000000),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(heat.icon, size: 17, color: heat.ink),
                  const SizedBox(width: 6),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        percent,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: heat.ink,
                        ),
                      ),
                      if (!one)
                        Text(
                          '${g.items.length} markets',
                          style: TextStyle(
                            fontSize: 10.5,
                            height: 1.1,
                            fontWeight: FontWeight.w700,
                            color: heat.ink,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Marker _shop(MapGroup<MarketShop> g, MapCamera camera) {
    final first = g.items.first;
    final one = g.items.length == 1;
    return Marker(
      key: ValueKey('${first.id}${g.items.length}'),
      point: g.center(shopPlace),
      width: 50,
      height: 46,
      child: PressScale(
        semanticLabel: one ? first.name : '${g.items.length} shops',
        onTap: () => one || camera.zoom >= 16.5
            ? widget.onShop(first)
            : widget.onGroup(g.items.map(shopPlace).toList()),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: one && first.premium
                    ? goldColor
                    : const Color(0xFF0A7FA3),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: const [
                  BoxShadow(color: Color(0x55000000), blurRadius: 7),
                ],
              ),
              child: const Icon(
                Icons.storefront_rounded,
                color: Colors.white,
                size: 19,
              ),
            ),
            if (!one)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1.5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    '${g.items.length}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF075F7B),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

Marker _you(LatLng me) => Marker(
  point: me,
  width: 58,
  height: 58,
  child: IgnorePointer(
    child: Semantics(
      container: true,
      label: 'You are here',
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF1A73E8).withValues(alpha: 0.22),
          shape: BoxShape.circle,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A73E8),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: const [
              BoxShadow(color: Color(0x66000000), blurRadius: 6),
            ],
          ),
        ),
      ),
    ),
  ),
);

/// Two rings that spread out from the spot and fade, one after the other.
class _Pulse extends CustomPainter {
  final Animation<double> turn;
  final Color color;
  _Pulse(this.turn, this.color) : super(repaint: turn);

  @override
  void paint(Canvas canvas, Size size) {
    if (!turn.isAnimating) return;
    for (final shift in const [0.0, 0.5]) {
      final t = (turn.value + shift) % 1;
      canvas.drawCircle(
        size.center(Offset.zero),
        size.width / 2 * (0.22 + 0.76 * Curves.easeOut.transform(t)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4 - 2.5 * t
          ..color = color.withValues(alpha: 0.85 * (1 - t)),
      );
    }
  }

  @override
  bool shouldRepaint(_Pulse old) => old.color != color;
}

/// Labels grow in when they appear.
class _PopIn extends StatelessWidget {
  final Widget child;
  const _PopIn({required this.child});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0.6, end: 1),
    duration: MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 340),
    curve: Curves.easeOutBack,
    builder: (_, v, child) => Transform.scale(scale: v, child: child),
    child: child,
  );
}
