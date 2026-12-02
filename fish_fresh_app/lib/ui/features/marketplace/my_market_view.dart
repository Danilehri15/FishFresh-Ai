import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import 'create_listing_view.dart';
import 'listing_detail_view.dart';
import 'market_widgets.dart';
import 'shop_apply_view.dart';
import 'shop_view.dart';

/// The signed-in user's seller area: shop status + their listings.
class MyMarketView extends StatefulWidget {
  const MyMarketView({super.key});

  @override
  State<MyMarketView> createState() => _MyMarketViewState();
}

class _MyMarketViewState extends State<MyMarketView> {
  final _api = MarketplaceApiService.instance;
  MyMarket? _data;
  String? _error;
  String? _busyId;

  String get _userId => context.read<AppStateProvider>().userId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final d = await _api.fetchMine(_userId);
      if (mounted) {
        setState(() {
          _data = d;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  Future<void> _run(String id, Future<void> Function() action) async {
    setState(() => _busyId = id);
    try {
      await action();
      await _load();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busyId = null);
    }
  }

  Future<void> _push(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final d = _data;
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Shop & Listings'),
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
        ],
      ),
      // Only an approved shop can post listings.
      floatingActionButton: d == null || !d.canList
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _push(const CreateListingView()),
              icon: const Icon(Icons.add),
              label: const Text('Sell fish'),
            ),
      body: d == null
          ? Center(
              child: _error == null
                  ? const CircularProgressIndicator()
                  : MarketEmpty(
                      icon: Icons.cloud_off,
                      title: 'Could not load',
                      body: _error!,
                      action: OutlinedButton(
                        onPressed: _load,
                        child: const Text('Try again'),
                      ),
                    ),
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                    children: [
                      _shopCard(d.shop),
                      if (d.canList || d.listings.isNotEmpty) ...[
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Text(
                              'My listings',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: context.headingColor,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              d.limits.unlimited
                                  ? '${d.limits.active} active · unlimited'
                                  : '${d.limits.active} of ${d.limits.maxActive} active',
                              style: TextStyle(
                                fontSize: 12,
                                color: context.mutedText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          d.limits.premium
                              ? 'Premium: unlimited listings, live ${d.limits.listingDays} days. '
                                    'Top listings: ${d.limits.top} of ${d.limits.maxTop} used.'
                              : 'Free: 3 active listings, live ${d.limits.listingDays} days. Premium shops get '
                                    'unlimited listings, 7 days and 2 Top listings.',
                          style: TextStyle(
                            fontSize: 12,
                            color: context.mutedText,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (d.listings.isEmpty && d.canList)
                          MarketEmpty(
                            icon: Icons.sell_outlined,
                            title: 'Nothing listed yet',
                            body:
                                'Post your first fish: it takes a minute, and our AI can verify it is fresh.',
                            action: FilledButton.icon(
                              onPressed: () => _push(const CreateListingView()),
                              icon: const Icon(Icons.add),
                              label: const Text('Sell fish'),
                            ),
                          )
                        else
                          for (final l in d.listings)
                            ListingCard(
                              listing: l,
                              onTap: () =>
                                  _push(ListingDetailView(listingId: l.id)),
                              trailing: _actions(l),
                            ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _actions(MarketListing l) {
    if (_busyId == l.id) {
      return Row(
        children: [
          const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 8),
          Text(
            'Working…',
            style: TextStyle(fontSize: 12, color: context.mutedText),
          ),
        ],
      );
    }
    final small = TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      minimumSize: const Size(0, 32),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
    return Wrap(
      spacing: 2,
      children: [
        if (l.status == 'active')
          TextButton.icon(
            style: small,
            onPressed: () => _run(l.id, () async {
              final res = await _api.verifyWithAi(l.id, _userId);
              if (mounted) showAiResultDialog(context, res.aiCheck);
            }),
            icon: const Icon(Icons.auto_awesome, size: 16),
            label: Text(
              l.aiCheck == null ? 'Verify with AI' : 'Re-check with AI',
            ),
          ),
        if (l.status == 'active' && _data!.limits.premium)
          TextButton.icon(
            style: small,
            onPressed: !l.featured && !_data!.limits.canAddTop
                ? () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'You can have 2 Top listings. Remove Top from one first.',
                      ),
                    ),
                  )
                : () =>
                      _run(l.id, () => _api.setTop(l.id, _userId, !l.featured)),
            icon: Icon(
              l.featured ? Icons.star : Icons.star_border,
              size: 16,
              color: goldColor,
            ),
            label: Text(l.featured ? 'Remove Top' : 'Make Top'),
          ),
        if (l.status == 'active')
          TextButton(
            style: small,
            onPressed: () =>
                _run(l.id, () => _api.setListingStatus(l.id, _userId, 'sold')),
            child: const Text('Mark sold'),
          )
        else
          TextButton(
            style: small,
            onPressed: () => _run(
              l.id,
              () => _api.setListingStatus(l.id, _userId, 'active'),
            ),
            child: const Text('List again'),
          ),
        TextButton(
          style: small.copyWith(
            foregroundColor: WidgetStatePropertyAll(spoiledColor(context)),
          ),
          onPressed: () =>
              _run(l.id, () => _api.setListingStatus(l.id, _userId, 'removed')),
          child: const Text('Remove'),
        ),
      ],
    );
  }

  Widget _shopCard(MarketShop? s) {
    late final IconData icon;
    late final Color color;
    late final String title;
    late final String body;
    Widget? action;

    switch (s?.status) {
      case null:
        icon = Icons.add_business;
        color = context.accentColor;
        title = 'Open your own shop';
        body =
            'Only approved shops can sell fish on Fish Fresh. Your shop gets its own page, an "Approved shop" badge, '
            'and a pin on the Heatmap. An admin reviews each shop before it goes live.';
        action = FilledButton.icon(
          onPressed: () => _push(const ShopApplyView()),
          icon: const Icon(Icons.storefront),
          label: const Text('Apply for a shop'),
        );
      case 'pending':
        icon = Icons.hourglass_top;
        color = context.isDark
            ? const Color(0xFFFFB74D)
            : AppTheme.warningOrange;
        title = '${s!.name}: waiting for approval';
        body =
            'An admin will review your shop soon. You can start listing fish as soon as it is approved.';
        action = OutlinedButton(
          onPressed: () => _push(ShopApplyView(existing: s)),
          child: const Text('Edit application'),
        );
      case 'approved':
        icon = Icons.verified;
        color = freshColor(context);
        title = '${s!.name} is live';
        body =
            '${s.area}, ${s.city} · ${s.activeListings} active listings · shown on the Heatmap.';
        action = FilledButton.icon(
          onPressed: () => _push(ShopView(shopId: s.id)),
          icon: const Icon(Icons.storefront),
          label: const Text('View my shop page'),
        );
      case 'rejected':
        icon = Icons.cancel_outlined;
        color = spoiledColor(context);
        title = 'Shop application not approved';
        body = s!.rejectReason.isEmpty
            ? 'You can update the details and apply again.'
            : 'Reason: ${s.rejectReason}';
        action = FilledButton(
          onPressed: () => _push(ShopApplyView(existing: s)),
          child: const Text('Apply again'),
        );
      default:
        icon = Icons.pause_circle_outline;
        color = spoiledColor(context);
        title = '${s!.name} is suspended';
        body = s.rejectReason.isEmpty
            ? 'Please contact support.'
            : 'Reason: ${s.rejectReason}';
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: context.isDark ? 0.14 : 0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: context.textColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(
              fontSize: 13,
              color: context.textColor,
              height: 1.3,
            ),
          ),
          if (action != null) ...[const SizedBox(height: 12), action],
        ],
      ),
    );
  }
}
