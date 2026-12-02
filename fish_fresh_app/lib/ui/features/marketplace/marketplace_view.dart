import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../../core/theme_controller.dart';
import '../market/market_view.dart';
import 'create_listing_view.dart';
import 'listing_detail_view.dart';
import 'market_widgets.dart';
import 'my_market_view.dart';

/// Bottom-bar "Market" tab: the vendor marketplace + the existing live prices.
class MarketHubView extends StatelessWidget {
  const MarketHubView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Fish Market'),
          actions: [
            IconButton(
              tooltip: 'My shop & listings',
              icon: const Icon(Icons.storefront),
              onPressed: () => openSellerArea(context, const MyMarketView()),
            ),
          ],
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.shopping_basket_outlined), text: 'Buy Fish'),
              Tab(icon: Icon(Icons.price_change_outlined), text: 'Live Prices'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [MarketplaceView(), MarketView(embedded: true)],
        ),
      ),
    );
  }
}

/// Selling needs an account: send logged-out users to the Account tab first.
Future<bool?> openSellerArea(BuildContext context, Widget page) async {
  final state = context.read<AppStateProvider>();
  if (!state.isLoggedIn) {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.lock_outline),
        title: const Text('Log in to open a shop'),
        content: const Text(
          'Create a free account or log in from the Account tab, then open your fish shop.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    return null;
  }
  return Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => page));
}

class MarketplaceView extends StatefulWidget {
  const MarketplaceView({super.key});

  @override
  State<MarketplaceView> createState() => _MarketplaceViewState();
}

class _MarketplaceViewState extends State<MarketplaceView>
    with AutomaticKeepAliveClientMixin {
  final _api = MarketplaceApiService.instance;
  List<MarketListing> _listings = [];
  bool _loading = true;
  String? _error;
  String _city = 'Islamabad';
  String _species = 'all';
  bool _verifiedOnly = false;
  String _sort = 'featured';

  static const _sorts = {
    'featured': 'Top listings first',
    'freshest': 'Freshest (AI)',
    'price_low': 'Price: low to high',
    'price_high': 'Price: high to low',
    'newest': 'Newest',
  };

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final items = await _api.fetchListings(
        city: _city,
        species: _species,
        verifiedOnly: _verifiedOnly,
        sort: _sort,
        userId: context.read<AppStateProvider>().userId,
      );
      if (!mounted) return;
      setState(() {
        _listings = items;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  Future<void> _sell() async {
    final created = await openSellerArea(context, const CreateListingView());
    if (created == true) _load();
  }

  void _open(MarketListing l) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ListingDetailView(listingId: l.id)),
    );
    _load();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    // Rebuild every row when dark mode flips (rows built while hidden keep old colours).
    final dark = context.watch<ThemeController>().isDark;
    final verified = _listings
        .where((l) => l.aiCheck?.isVerified ?? false)
        .length;

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        key: ValueKey(dark),
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 90),
        children: [
          _sellBanner(),
          const SizedBox(height: 12),
          _filters(),
          const SizedBox(height: 6),
          if (!_loading && _error == null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8, left: 2),
              child: Text(
                '${_listings.length} listings · $verified AI-verified',
                style: TextStyle(fontSize: 12, color: context.mutedText),
              ),
            ),
          if (_loading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_error != null)
            MarketEmpty(
              icon: Icons.cloud_off,
              title: 'Could not load the market',
              body: _error!,
              action: OutlinedButton(
                onPressed: _load,
                child: const Text('Try again'),
              ),
            )
          else if (_listings.isEmpty)
            MarketEmpty(
              icon: Icons.set_meal,
              title: 'No fish listed here yet',
              body: 'Try another city or filter, or be the first to sell.',
              action: FilledButton.icon(
                onPressed: _sell,
                icon: const Icon(Icons.add),
                label: const Text('Sell fish'),
              ),
            )
          else
            for (final l in _listings)
              ListingCard(listing: l, onTap: () => _open(l)),
        ],
      ),
    );
  }

  Widget _sellBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00695C), Color(0xFF00897B)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.sell, color: Colors.white, size: 30),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Own a fish shop?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Open your shop on Fish Fresh and let our AI prove your fish is fresh.',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF00695C),
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
            onPressed: _sell,
            child: const Text(
              'Sell fish',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filters() {
    InputDecoration deco(String label) => InputDecoration(
      labelText: label,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: _city,
                isExpanded: true,
                decoration: deco('City'),
                items: [
                  const DropdownMenuItem(
                    value: 'all',
                    child: Text('All cities'),
                  ),
                  for (final c in marketCities)
                    DropdownMenuItem(value: c, child: Text(c)),
                ],
                onChanged: (v) {
                  _city = v!;
                  _load();
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: _species,
                isExpanded: true,
                decoration: deco('Fish'),
                items: [
                  const DropdownMenuItem(value: 'all', child: Text('All fish')),
                  for (final e in marketSpecies.entries)
                    DropdownMenuItem(
                      value: e.key,
                      child: Text(e.value, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: (v) {
                  _species = v!;
                  _load();
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            FilterChip(
              avatar: Icon(
                Icons.verified,
                size: 16,
                color: freshColor(context),
              ),
              label: const Text('AI-verified only'),
              selected: _verifiedOnly,
              onSelected: (v) {
                _verifiedOnly = v;
                _load();
              },
            ),
            const Spacer(),
            PopupMenuButton<String>(
              tooltip: 'Sort',
              initialValue: _sort,
              onSelected: (v) {
                _sort = v;
                _load();
              },
              itemBuilder: (_) => [
                for (final e in _sorts.entries)
                  PopupMenuItem(value: e.key, child: Text(e.value)),
              ],
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.sort, size: 18, color: context.accentColor),
                    const SizedBox(width: 4),
                    Text(
                      _sorts[_sort]!,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: context.accentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
