import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import 'create_listing_view.dart';
import 'listing_detail_view.dart';
import 'market_widgets.dart';
import 'shop_apply_view.dart';
import 'shop_view.dart';
import '../../core/top_toast.dart';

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
        showErrorToast(context, e);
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
        title: const Text('My shop'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      // Only an approved shop can post listings.
      floatingActionButton: d == null || !d.canList
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _push(const CreateListingView()),
              icon: const Icon(Icons.add),
              label: const Text('Add fish'),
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
                    padding: const EdgeInsets.fromLTRB(18, 6, 18, 100),
                    children: [
                      _shopCard(d.shop),
                      if (d.canList || d.listings.isNotEmpty) ...[
                        const SizedBox(height: 18),
                        SectionTitle(
                          'My fish',
                          trailing: Text(
                            d.limits.unlimited
                                ? '${d.limits.active} listed'
                                : '${d.limits.active} of ${d.limits.maxActive} used',
                            style: TextStyle(
                              fontSize: 13.5,
                              color: context.mutedText,
                            ),
                          ),
                        ),
                        if (!d.limits.premium)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
                            child: Text(
                              'Premium shops can list as many as they want.',
                              style: TextStyle(
                                fontSize: 13,
                                color: context.mutedText,
                              ),
                            ),
                          ),
                        if (d.listings.isEmpty && d.canList)
                          MarketEmpty(
                            icon: Icons.sell_outlined,
                            title: 'Nothing listed yet',
                            body: 'Add your first fish.',
                            action: FilledButton.icon(
                              onPressed: () => _push(const CreateListingView()),
                              icon: const Icon(Icons.add),
                              label: const Text('Add fish'),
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
            label: Text(l.aiCheck == null ? 'Check with AI' : 'Check again'),
          ),
        if (l.status == 'active' && _data!.limits.premium)
          TextButton.icon(
            style: small,
            onPressed: !l.featured && !_data!.limits.canAddTop
                ? () => showTopToast(
                    context,
                    'You can have 2 Top listings. Remove Top from one first.',
                    icon: Icons.star_rounded,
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
        body = 'Sell your fish here. We check every shop before it opens.';
        action = FilledButton.icon(
          onPressed: () => _push(const ShopApplyView()),
          icon: const Icon(Icons.storefront),
          label: const Text('Open a shop'),
        );
      case 'pending':
        icon = Icons.hourglass_top;
        color = context.amberTone.fg;
        title = 'Waiting for approval';
        body = 'We are checking ${s!.name}. You can sell once it is approved.';
        action = OutlinedButton(
          onPressed: () => _push(ShopApplyView(existing: s)),
          child: const Text('Edit application'),
        );
      case 'approved':
        icon = Icons.verified;
        color = freshColor(context);
        title = '${s!.name} is live';
        body = '${s.area}, ${s.city}';
        action = FilledButton.icon(
          onPressed: () => _push(ShopView(shopId: s.id)),
          icon: const Icon(Icons.storefront),
          label: const Text('See my shop'),
        );
      case 'rejected':
        icon = Icons.cancel_outlined;
        color = spoiledColor(context);
        title = 'Not approved';
        body = s!.rejectReason.isEmpty
            ? 'Update your details and apply again.'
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

    return SoftCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconTile(
                icon,
                Tone(color, color.withValues(alpha: 0.14)),
                size: 46,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: context.headingColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(
              fontSize: 14,
              color: context.mutedText,
              height: 1.4,
            ),
          ),
          if (action != null) ...[const SizedBox(height: 14), action],
        ],
      ),
    );
  }
}
