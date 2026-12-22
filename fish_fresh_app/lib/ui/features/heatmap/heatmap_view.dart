import 'dart:math' as math;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../data/services/api_service.dart';
import '../../../data/models/heatmap_model.dart';
import '../../core/map_style.dart';
import '../../core/theme.dart';
import '../../../data/models/market_models.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/top_toast.dart';
import '../../core/ui_kit.dart';
import '../marketplace/market_widgets.dart' show VerifiedShopIcon;
import '../marketplace/shop_view.dart';
import 'heat_layer.dart';

class HeatmapView extends StatefulWidget {
  const HeatmapView({super.key});

  @override
  State<HeatmapView> createState() => _HeatmapViewState();
}

class _HeatmapViewState extends State<HeatmapView>
    with SingleTickerProviderStateMixin {
  final ApiService _apiService = ApiService();
  final MapController _mapController = MapController();
  late final AnimationController _fly;
  (LatLng, double) _from = (const LatLng(0, 0), 0),
      _to = (const LatLng(0, 0), 0);
  bool _isLoading = true;
  late Future<void> _loading;
  LatLng? _me;
  bool _open = false; // the Map tab is the one on screen
  bool _moved = false; // the map already went somewhere, leave it there
  String _selectedCity = 'all';
  List<MarketHeatmapPoint> _heatmapData = [];
  List<MarketShop> _shops = []; // approved marketplace shops
  bool _showShops = true;

  static const _cities = {
    'all': 'All cities',
    'Karachi': 'Karachi',
    'Lahore': 'Lahore',
    'Islamabad': 'Islamabad',
    'Rawalpindi': 'Rawalpindi',
  };
  static const _cityCenters = {
    'Karachi': LatLng(24.8500, 67.0200),
    'Lahore': LatLng(31.5500, 74.3300),
    'Islamabad': LatLng(33.6800, 73.0500),
    'Rawalpindi': LatLng(33.6000, 73.0500),
  };

  /// Karachi, Lahore and Islamabad all in view, clear of the buttons.
  static MapCamera _allCities(math.Point<double> size) => CameraFit.coordinates(
    coordinates: _cityCenters.values.toList(),
    padding: const EdgeInsets.fromLTRB(84, 190, 84, 230),
  ).fit(MapCamera.initialCamera(const MapOptions()).withNonRotatedSize(size));

  @override
  void initState() {
    super.initState();
    _fly = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..addListener(_flyStep);
    _loading = _fetchData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final open = Visibility.of(context);
    if (open && !_open) {
      if (!_isLoading) _loading = _fetchData(); // with the scans made since
      if (_me == null) _openNearMe();
    }
    _open = open;
  }

  /// Loads every city at once. What is on the map stays until the new numbers
  /// are in, also when the server does not answer.
  Future<void> _fetchData() async {
    if (_heatmapData.isEmpty) setState(() => _isLoading = true);
    final (markets, shops) = await (
      _apiService.fetchHeatmapData(),
      MarketplaceApiService.instance.fetchShops().catchError((_) => _shops),
    ).wait;
    if (!mounted) return;
    setState(() {
      final scanned = markets.where((m) => m.totalScans > 0).toList();
      if (scanned.isNotEmpty) _heatmapData = scanned;
      _shops = shops;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _fly.dispose();
    super.dispose();
  }

  /// Glides the map to a place instead of jumping.
  void _flyTo(LatLng center, double zoom) {
    _moved = true;
    final now = _mapController.camera;
    _from = (now.center, now.zoom);
    _to = (center, zoom);
    if (MediaQuery.of(context).disableAnimations) {
      _mapController.move(center, zoom);
    } else {
      _fly.forward(from: 0);
    }
  }

  void _flyStep() {
    final t = Curves.easeInOutCubic.transform(_fly.value);
    final (a, za) = _from;
    final (b, zb) = _to;
    _mapController.move(
      LatLng(
        a.latitude + (b.latitude - a.latitude) * t,
        a.longitude + (b.longitude - a.longitude) * t,
      ),
      za + (zb - za) * t,
    );
  }

  (LatLng, double) _around(List<LatLng> places) {
    final view = CameraFit.coordinates(
      coordinates: places,
      padding: const EdgeInsets.fromLTRB(80, 130, 80, 130),
      maxZoom: 15,
    ).fit(_mapController.camera);
    return (view.center, view.zoom);
  }

  void _openGroup(List<LatLng> places) {
    final (center, zoom) = _around(places);
    // always go closer, also when the places are almost on top of each other
    final closer = math.max(zoom, _mapController.camera.zoom + 1);
    _flyTo(center, math.min(closer, 17));
  }

  void _chooseCity(String city) {
    setState(() => _selectedCity = city);
    final center = _cityCenters[city];
    if (center != null) {
      _flyTo(center, 12);
    } else {
      final all = _allCities(_mapController.camera.nonRotatedSize);
      _flyTo(all.center, all.zoom);
    }
  }

  /// Asks for location the way a scan does. Null when it is not allowed.
  Future<LatLng?> _findMe() async {
    var allowed = await Geolocator.checkPermission();
    if (allowed == LocationPermission.denied) {
      allowed = await Geolocator.requestPermission();
    }
    if (allowed == LocationPermission.denied ||
        allowed == LocationPermission.deniedForever) {
      return null;
    }
    final at = await Geolocator.getCurrentPosition(
      // a browser may reuse the spot it found a moment ago, that is faster
      locationSettings: kIsWeb
          ? WebSettings(
              accuracy: LocationAccuracy.medium,
              maximumAge: const Duration(minutes: 5),
            )
          : null,
    ).timeout(const Duration(seconds: 20));
    final me = LatLng(at.latitude, at.longitude);
    if (mounted) setState(() => _me = me);
    return me;
  }

  /// You and the closest markets in one view. False if none are within 60 km.
  bool _showNear(LatLng me) {
    double away(LatLng place) => const Distance()(me, place);
    final near = _heatmapData.map(marketPlace).where((p) => away(p) < 60000);
    if (near.isEmpty) return false;
    final closest = near.toList()..sort((a, b) => away(a).compareTo(away(b)));
    final (center, zoom) = _around([me, ...closest.take(3)]);
    _flyTo(center, zoom);
    return true;
  }

  /// Opening the Map tab asks for location. If the answer is no, all cities
  /// simply stay in view.
  Future<void> _openNearMe() async {
    try {
      final me = await _findMe();
      await _loading;
      if (me != null && mounted && !_moved) _showNear(me);
    } catch (_) {}
  }

  Future<void> _nearMe() async {
    String? problem;
    try {
      final me = await _findMe();
      if (me == null) {
        problem = 'Allow location to find markets near you.';
      } else if (mounted && !_showNear(me)) {
        _flyTo(me, 12);
        problem = 'No markets near you yet.';
      }
    } catch (_) {
      problem = 'Turn on location first.';
    }
    if (mounted && problem != null) {
      showTopToast(context, problem, icon: Icons.location_off_rounded);
    }
  }

  void _showShopDetails(MarketShop shop) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  IconTile(
                    Icons.storefront_rounded,
                    shop.premium ? ctx.amberTone : ctx.blueTone,
                    size: 52,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                shop.name,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: ctx.headingColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            const VerifiedShopIcon(size: 17),
                          ],
                        ),
                        Text(
                          '${shop.area}, ${shop.city} · ${shop.activeListings} fish',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: ctx.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ElevatedButton(
                child: const Text('Visit shop'),
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ShopView(shopId: shop.id),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  (String, Tone, IconData) _rating(BuildContext c, double score) {
    if (score >= 0.6) {
      return ('Good place to buy', c.freshTone, Icons.thumb_up_rounded);
    }
    if (score >= 0.4) {
      return ('Check the fish well', c.amberTone, Icons.visibility_rounded);
    }
    return ('Better avoid', c.redTone, Icons.do_not_disturb_on_rounded);
  }

  void _showMarketDetails(MarketHeatmapPoint market) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        final score = market.avgFreshnessScore.clamp(0.0, 1.0);
        final (label, tone, icon) = _rating(ctx, score);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            market.title,
                            style: TextStyle(
                              fontSize: 21,
                              height: 1.2,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4,
                              color: ctx.headingColor,
                            ),
                          ),
                          if (market.subtitle.isNotEmpty) ...[
                            const SizedBox(height: 3),
                            Text(
                              market.subtitle,
                              style: TextStyle(
                                fontSize: 14,
                                color: ctx.mutedText,
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          Pill(label, tone, icon: icon),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 92,
                      height: 92,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: score),
                        duration: MediaQuery.of(ctx).disableAnimations
                            ? Duration.zero
                            : const Duration(milliseconds: 900),
                        curve: Curves.easeOutCubic,
                        builder: (_, v, _) => Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: v,
                              strokeWidth: 9,
                              strokeCap: StrokeCap.round,
                              color: tone.fg,
                              backgroundColor: tone.bg,
                            ),
                            Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${(v * 100).round()}%',
                                    style: TextStyle(
                                      fontSize: 20,
                                      height: 1.1,
                                      fontWeight: FontWeight.w800,
                                      color: ctx.headingColor,
                                    ),
                                  ),
                                  Text(
                                    'fresh',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: ctx.mutedText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    _CountBox(
                      market.totalScans,
                      market.totalScans == 1 ? 'scan' : 'scans',
                      Icons.photo_camera_rounded,
                      ctx.blueTone,
                    ),
                    const SizedBox(width: 10),
                    _CountBox(
                      market.freshCount,
                      'fresh',
                      Icons.check_circle_rounded,
                      ctx.freshTone,
                    ),
                    const SizedBox(width: 10),
                    _CountBox(
                      market.spoiledCount,
                      'spoiled',
                      Icons.cancel_rounded,
                      ctx.redTone,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          LayoutBuilder(
            builder: (context, box) {
              final start = _allCities(math.Point(box.maxWidth, box.maxHeight));
              return FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: start.center,
                  initialZoom: start.zoom,
                  backgroundColor: context.subtleFill,
                  interactionOptions: mapGestures,
                  onPositionChanged: (_, byHand) {
                    if (!byHand) return;
                    _moved = true;
                    _fly.stop();
                  },
                ),
                children: [
                  const CalmTiles(),
                  HeatLayer(
                    markets: _heatmapData,
                    shops: _showShops ? _shops : const [],
                    me: _me,
                    onMarket: _showMarketDetails,
                    onShop: _showShopDetails,
                    onGroup: _openGroup,
                  ),
                  const MapCredit(alignment: Alignment.bottomCenter),
                ],
              );
            },
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  height: 62,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                    children: [
                      MenuPill(
                        icon: Icons.place_rounded,
                        value: _selectedCity,
                        options: _cities,
                        onSelected: _chooseCity,
                      ),
                      FilterChip(
                        avatar: Icon(
                          Icons.storefront_rounded,
                          size: 18,
                          color: context.blueTone.fg,
                        ),
                        label: Text('Shops (${_shops.length})'),
                        selected: _showShops,
                        color: WidgetStateProperty.resolveWith(
                          (st) => st.contains(WidgetState.selected)
                              ? context.blueTone.bg
                              : context.surfaceColor,
                        ),
                        onSelected: (v) => setState(() => _showShops = v),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: IconButton(
                    tooltip: 'Near me',
                    style: IconButton.styleFrom(
                      backgroundColor: context.surfaceColor,
                      foregroundColor: context.accentColor,
                      fixedSize: const Size(48, 48),
                    ),
                    icon: const Icon(Icons.my_location_rounded),
                    onPressed: _nearMe,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 14,
            bottom: 18,
            child: _isLoading
                ? _panel(
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.4),
                    ),
                  )
                : _panel(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [for (final h in Heat.values) _legend(h)],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _panel(Widget child) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: context.surfaceColor,
      borderRadius: BorderRadius.circular(18),
    ),
    child: child,
  );

  Widget _legend(Heat heat) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(color: heat.fill, shape: BoxShape.circle),
          child: Icon(heat.icon, size: 13, color: heat.ink),
        ),
        const SizedBox(width: 8),
        Text(
          heat.label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: context.textColor,
          ),
        ),
      ],
    ),
  );
}

/// A coloured box with one number in it, counting up when it opens.
class _CountBox extends StatelessWidget {
  final int count;
  final String label;
  final IconData icon;
  final Tone tone;
  const _CountBox(this.count, this.label, this.icon, this.tone);

  @override
  Widget build(BuildContext context) => Expanded(
    child: MergeSemantics(
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
        decoration: BoxDecoration(
          color: tone.bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: tone.fg.withValues(alpha: 0.28)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: tone.fg),
            const SizedBox(height: 8),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: count.toDouble()),
              duration: MediaQuery.of(context).disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (_, v, _) => Text(
                '${v.round()}',
                style: TextStyle(
                  fontSize: 26,
                  height: 1.1,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: tone.fg,
                ),
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: tone.fg,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
