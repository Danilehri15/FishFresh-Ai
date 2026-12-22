import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../data/services/api_service.dart';
import '../../../data/models/heatmap_model.dart';
import '../../core/theme.dart';
import '../../../data/models/market_models.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/top_toast.dart';
import '../../core/ui_kit.dart';
import '../marketplace/market_widgets.dart' show VerifiedShopIcon, goldColor;
import '../marketplace/shop_view.dart';

class HeatmapView extends StatefulWidget {
  const HeatmapView({super.key});

  @override
  State<HeatmapView> createState() => _HeatmapViewState();
}

class _HeatmapViewState extends State<HeatmapView> {
  final ApiService _apiService = ApiService();
  final MapController _mapController = MapController();
  bool _isLoading = true;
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

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() => _isLoading = true);
    try {
      final data = await _apiService.fetchHeatmapData(city: _selectedCity);
      List<MarketShop> shops = [];
      try {
        shops = await MarketplaceApiService.instance.fetchShops(
          city: _selectedCity,
        );
      } catch (_) {} // the heatmap still works if the marketplace is offline

      if (!mounted) return;
      setState(() {
        _heatmapData = data;
        _shops = shops;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _chooseCity(String city) {
    setState(() => _selectedCity = city);
    _mapController.move(_getMapCenter(), _getMapZoom());
    _fetchData();
  }

  Future<void> _goToMe() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw 'Turn on location first.';
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw 'Allow location to find markets near you.';
      }
      final pos = await Geolocator.getCurrentPosition();
      if (mounted) {
        _mapController.move(LatLng(pos.latitude, pos.longitude), 14);
      }
    } catch (e) {
      if (mounted) {
        showTopToast(context, '$e', icon: Icons.location_off_rounded);
      }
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
                            market.marketName,
                            style: TextStyle(
                              fontSize: 21,
                              height: 1.2,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4,
                              color: ctx.headingColor,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            market.city,
                            style: TextStyle(
                              fontSize: 14,
                              color: ctx.mutedText,
                            ),
                          ),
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
                const SizedBox(height: 18),
                Text(
                  'From ${market.totalScans} scans: '
                  '${market.freshCount} fresh, ${market.spoiledCount} spoiled',
                  style: TextStyle(fontSize: 14, color: ctx.mutedText),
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
    final dark = context.isDark;
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _getMapCenter(),
              initialZoom: _getMapZoom(),
              backgroundColor: context.subtleFill,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.fish_fresh_app',
                tileBuilder: dark ? darkModeTileBuilder : null,
              ),
              CircleLayer(
                circles: [
                  for (final m in _heatmapData)
                    CircleMarker(
                      point: LatLng(m.latitude, m.longitude),
                      color: m.color.withValues(alpha: 0.16),
                      borderStrokeWidth: 0,
                      radius: (22 + m.totalScans / 2).clamp(22.0, 44.0),
                    ),
                ],
              ),
              MarkerLayer(
                markers: [
                  for (final m in _heatmapData)
                    Marker(
                      point: LatLng(m.latitude, m.longitude),
                      width: 48,
                      height: 30,
                      child: PressScale(
                        semanticLabel: m.marketName,
                        onTap: () => _showMarketDetails(m),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: m.color,
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: const [
                              BoxShadow(color: Colors.black26, blurRadius: 6),
                            ],
                          ),
                          child: Text(
                            '${(m.avgFreshnessScore * 100).round()}%',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              if (_showShops)
                MarkerLayer(
                  markers: [
                    for (final shop in _shops)
                      Marker(
                        point: LatLng(shop.latitude, shop.longitude),
                        width: 38,
                        height: 38,
                        child: PressScale(
                          semanticLabel: shop.name,
                          onTap: () => _showShopDetails(shop),
                          child: Container(
                            decoration: BoxDecoration(
                              color: shop.premium
                                  ? goldColor
                                  : const Color(0xFF0A7FA3),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.white, width: 2),
                              boxShadow: const [
                                BoxShadow(color: Colors.black26, blurRadius: 6),
                              ],
                            ),
                            child: const Icon(
                              Icons.storefront_rounded,
                              color: Colors.white,
                              size: 19,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
            ],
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
                    onPressed: _goToMe,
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
                      children: [
                        _legend('Good', AppTheme.freshGreen),
                        _legend('Careful', const Color(0xFFE09A1A)),
                        _legend('Avoid', AppTheme.spoiledRed),
                      ],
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

  Widget _legend(String label, Color color) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: context.textColor,
          ),
        ),
      ],
    ),
  );

  LatLng _getMapCenter() => switch (_selectedCity) {
    'Karachi' => const LatLng(24.8500, 67.0200),
    'Lahore' => const LatLng(31.5500, 74.3300),
    'Islamabad' => const LatLng(33.6800, 73.0500),
    'Rawalpindi' => const LatLng(33.6000, 73.0500),
    _ => const LatLng(30.3753, 69.3451), // Pakistan
  };

  double _getMapZoom() => _selectedCity == 'all' ? 5.5 : 12;
}
