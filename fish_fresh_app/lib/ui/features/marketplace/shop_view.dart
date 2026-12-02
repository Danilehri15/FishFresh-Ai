import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import 'listing_detail_view.dart';
import 'market_widgets.dart';

/// Public page of an approved shop: details, map pin, contact and its fish.
class ShopView extends StatefulWidget {
  final String shopId;
  const ShopView({super.key, required this.shopId});

  @override
  State<ShopView> createState() => _ShopViewState();
}

class _ShopViewState extends State<ShopView> {
  MarketShop? _shop;
  List<MarketListing> _listings = [];
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final (shop, listings) = await MarketplaceApiService.instance.fetchShop(
        widget.shopId,
        userId: context.read<AppStateProvider>().userId,
      );
      if (mounted) {
        setState(() {
          _shop = shop;
          _listings = listings;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = _shop;
    return Scaffold(
      appBar: AppBar(title: Text(s?.name ?? 'Shop')),
      body: s == null
          ? Center(
              child: _error == null
                  ? const CircularProgressIndicator()
                  : MarketEmpty(
                      icon: Icons.storefront,
                      title: 'Shop not available',
                      body: _error!,
                    ),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: context.accentColor.withValues(
                            alpha: 0.15,
                          ),
                          child: Icon(
                            Icons.storefront,
                            size: 30,
                            color: context.accentColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      s.name,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: context.textColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const VerifiedShopIcon(size: 18),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${s.area}, ${s.city}',
                                style: TextStyle(color: context.mutedText),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _pill(
                          Icons.verified,
                          'Approved shop',
                          context.isDark
                              ? const Color(0xFF64B5F6)
                              : Colors.blue,
                        ),
                        if (s.premium)
                          _pill(
                            Icons.workspace_premium,
                            'Premium seller',
                            goldColor,
                          ),
                        _pill(
                          Icons.set_meal,
                          '${s.activeListings} fish listed',
                          context.accentColor,
                        ),
                        if (s.isDemo)
                          _pill(
                            Icons.science_outlined,
                            'Demo shop',
                            context.mutedText,
                          ),
                      ],
                    ),
                    if (s.description.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        s.description,
                        style: TextStyle(
                          color: context.textColor,
                          height: 1.35,
                        ),
                      ),
                    ],
                    if (s.address.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.place_outlined,
                            size: 16,
                            color: context.mutedText,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              s.address,
                              style: TextStyle(
                                fontSize: 13,
                                color: context.mutedText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: SizedBox(
                        height: 170,
                        child: FlutterMap(
                          options: MapOptions(
                            initialCenter: LatLng(s.latitude, s.longitude),
                            initialZoom: 15,
                          ),
                          children: [
                            TileLayer(
                              urlTemplate:
                                  'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                              userAgentPackageName:
                                  'com.example.fish_fresh_app',
                            ),
                            MarkerLayer(
                              markers: [
                                Marker(
                                  point: LatLng(s.latitude, s.longitude),
                                  width: 40,
                                  height: 40,
                                  alignment: Alignment.topCenter,
                                  child: const Icon(
                                    Icons.location_on,
                                    size: 40,
                                    color: Color(0xFFD32F2F),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    ContactButtons(
                      phone: s.phone,
                      whatsapp: s.whatsapp,
                      isDemo: s.isDemo,
                      message:
                          'Hi ${s.name}, I found your shop on Fish Fresh. What fresh fish do you have today?',
                    ),
                    const SizedBox(height: 4),
                    Center(
                      child: Text(
                        s.isDemo ? '${s.phone} (demo placeholder)' : s.phone,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.mutedText,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Fish for sale',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: context.headingColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (_listings.isEmpty)
                      const MarketEmpty(
                        icon: Icons.set_meal,
                        title: 'Nothing listed right now',
                        body: 'Check back later or call the shop.',
                      )
                    else
                      for (final l in _listings)
                        ListingCard(
                          listing: l,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ListingDetailView(listingId: l.id),
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _pill(IconData icon, String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: context.isDark ? 0.2 : 0.1),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    ),
  );
}
