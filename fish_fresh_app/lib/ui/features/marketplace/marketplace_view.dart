import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../../core/theme_controller.dart';
import '../../core/ui_kit.dart';
import '../market/market_view.dart';
import '../scan/result_view.dart' show heroGradient;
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
          title: const Text('Market'),
          actions: [
            IconButton(
              tooltip: 'My shop',
              icon: const Icon(Icons.store_rounded),
              onPressed: () => openSellerArea(context, const MyMarketView()),
            ),
            const SizedBox(width: 6),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: MaxWidth(
              child: Container(
                height: 48,
                margin: const EdgeInsets.fromLTRB(18, 2, 18, 10),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: context.subtleFill,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  splashBorderRadius: BorderRadius.circular(14),
                  indicator: BoxDecoration(
                    color: context.surfaceColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  tabs: const [
                    Tab(text: 'Buy fish'),
                    Tab(text: 'Prices'),
                  ],
                ),
              ),
            ),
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
        title: const Text('Log in first'),
        content: const Text('Log in from the Account tab to open a shop.'),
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
    'featured': 'Top first',
    'freshest': 'Freshest',
    'price_low': 'Cheapest',
    'price_high': 'Most expensive',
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
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        key: ValueKey(dark),
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 90),
        children: [
          _sellBanner(),
          const SizedBox(height: 12),
          _filters(),
          const SizedBox(height: 14),
          if (_loading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_error != null)
            MarketEmpty(
              icon: Icons.cloud_off,
              title: 'Could not load',
              body: _error!,
              action: OutlinedButton(
                onPressed: _load,
                child: const Text('Try again'),
              ),
            )
          else if (_listings.isEmpty)
            MarketEmpty(
              icon: Icons.set_meal,
              title: 'No fish here yet',
              body: 'Try another city or fish.',
              action: FilledButton.icon(
                onPressed: _sell,
                icon: const Icon(Icons.add),
                label: const Text('Sell fish'),
              ),
            )
          else
            for (final (i, l) in _listings.indexed)
              MaxWidth(
                child: Rise(
                  index: i,
                  child: ListingCard(listing: l, onTap: () => _open(l)),
                ),
              ),
        ],
      ),
    );
  }

  Widget _sellBanner() => MaxWidth(
    child: PressScale(
      semanticLabel: 'Sell fish',
      onTap: _sell,
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
        decoration: BoxDecoration(
          gradient: heroGradient,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            const Icon(Icons.storefront_rounded, color: Colors.white, size: 28),
            const SizedBox(width: 14),
            const Expanded(
              child: Text(
                'Own a fish shop?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                'Sell',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF00695C),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _filters() => MaxWidth(
    child: SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        children: [
          MenuPill(
            icon: Icons.place_rounded,
            value: _city,
            options: {'all': 'All cities', for (final c in marketCities) c: c},
            onSelected: (v) {
              _city = v;
              _load();
            },
          ),
          MenuPill(
            icon: Icons.set_meal_rounded,
            value: _species,
            options: {'all': 'All fish', ...marketSpecies},
            onSelected: (v) {
              _species = v;
              _load();
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              avatar: Icon(
                Icons.verified_rounded,
                size: 18,
                color: context.freshTone.fg,
              ),
              label: const Text('AI checked'),
              selected: _verifiedOnly,
              onSelected: (v) {
                _verifiedOnly = v;
                _load();
              },
            ),
          ),
          MenuPill(
            icon: Icons.swap_vert_rounded,
            value: _sort,
            options: _sorts,
            onSelected: (v) {
              _sort = v;
              _load();
            },
          ),
        ],
      ),
    ),
  );
}
