import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import '../scan/result_view.dart';
import 'market_widgets.dart';
import 'shop_view.dart';
import '../../core/top_toast.dart';

class ListingDetailView extends StatefulWidget {
  final String listingId;
  const ListingDetailView({super.key, required this.listingId});

  @override
  State<ListingDetailView> createState() => _ListingDetailViewState();
}

class _ListingDetailViewState extends State<ListingDetailView> {
  final _api = MarketplaceApiService.instance;
  MarketListing? _l;
  String? _error;
  bool _busy = false;

  String get _userId => context.read<AppStateProvider>().userId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final l = await _api.fetchListing(widget.listingId, userId: _userId);
      if (mounted) setState(() => _l = l);
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  Future<void> _verify() async {
    final listing = _l!;
    if (!listing.isMine) return _buyerCheck(listing);
    setState(() => _busy = true);
    try {
      final l = await _api.verifyWithAi(widget.listingId, _userId);
      if (!mounted) return;
      setState(() => _l = l);
      showAiResultDialog(context, l.aiCheck);
    } catch (e) {
      if (mounted) {
        showErrorToast(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Buyer's own check: shown only to this user and saved in their scan
  /// history (when logged in). The listing itself is not changed.
  Future<void> _buyerCheck(MarketListing l) async {
    setState(() => _busy = true);
    final state = context.read<AppStateProvider>();
    try {
      final photoFuture = _api.fetchPhoto(l);
      final (scan, saved) = await _api.buyerCheck(l.id, _userId);
      final photo = await photoFuture;
      if (saved) state.refreshData(); // show it in Home / Account history
      if (!mounted) return;
      showTopToast(
        context,
        saved ? 'Saved to your scans.' : 'Log in to save your checks.',
        kind: saved ? ToastKind.success : ToastKind.info,
      );
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultView(result: scan, imageBytes: photo),
        ),
      );
    } catch (e) {
      if (mounted) {
        showErrorToast(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setStatus(String status) async {
    setState(() => _busy = true);
    try {
      await _api.setListingStatus(widget.listingId, _userId, status);
      if (!mounted) return;
      if (status == 'removed') {
        Navigator.pop(context, true);
        return;
      }
      await _load();
    } catch (e) {
      if (mounted) {
        showErrorToast(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l;
    return Scaffold(
      appBar: AppBar(
        title: Text(fishName(l?.species, l?.speciesName ?? 'Fish')),
      ),
      body: l == null
          ? Center(
              child: _error == null
                  ? const CircularProgressIndicator()
                  : MarketEmpty(
                      icon: Icons.error_outline,
                      title: 'Listing not available',
                      body: _error!,
                    ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 40),
              children: [
                MaxWidth(
                  width: 720,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(26),
                        child: SizedBox(height: 270, child: ListingPhoto(l)),
                      ),
                      const SizedBox(height: 18),
                      Rise(child: _header(l)),
                      const SizedBox(height: 16),
                      Rise(index: 1, child: _aiSection(l)),
                      const SizedBox(height: 12),
                      Rise(index: 2, child: _sellerSection(l)),
                      const SizedBox(height: 16),
                      Rise(
                        index: 3,
                        child: l.isMine ? _ownerActions(l) : _contact(l),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _header(MarketListing l) {
    final p = l.priceCheck;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                  text: 'Rs ${l.pricePerKg}',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.7,
                    color: context.headingColor,
                  ),
                  children: [
                    TextSpan(
                      text: ' / kg',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                        color: context.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (l.featured) ...[
              const FeaturedRibbon(),
              const SizedBox(width: 6),
            ],
            PriceTagChip(p),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          [
            '${formatKg(l.quantityKg)} kg left',
            l.area.isEmpty ? l.city : '${l.area}, ${l.city}',
          ].join(' · '),
          style: TextStyle(fontSize: 14, color: context.mutedText),
        ),
        if (l.description.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            l.description,
            style: TextStyle(
              fontSize: 14.5,
              height: 1.45,
              color: context.textColor,
            ),
          ),
        ],
        if (l.status != 'active') ...[
          const SizedBox(height: 10),
          Pill('This listing is ${l.status}', context.redTone),
        ],
      ],
    );
  }

  Widget _aiSection(MarketListing l) {
    final c = l.aiCheck;
    final p = l.priceCheck;
    // The days count from the check, so an old check only says "when checked".
    final checked = c?.checkedAt;
    final recent =
        checked != null && DateTime.now().difference(checked).inHours < 24;
    final days = recent ? c?.shelfLifeDays?.round() ?? 0 : 0;
    final line = switch (c) {
      null => l.isMine ? 'Get the Fresh badge' : 'Not checked yet',
      _ when !c.isVerified => 'No clear fish in the photo',
      _ when !c.isFresh => 'Looks spoiled',
      _ when days > 0 =>
        'Fresh, keeps ${days == 1 ? '1 day' : '$days days'} in the fridge',
      _ => 'Fresh when checked',
    };
    return SoftCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconTile(
                Icons.auto_awesome_rounded,
                c == null || !c.isVerified
                    ? context.tealTone
                    : c.isFresh
                    ? context.freshTone
                    : context.redTone,
                size: 44,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AI check',
                      style: TextStyle(fontSize: 13, color: context.mutedText),
                    ),
                    Text(
                      line,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: context.headingColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (c != null &&
              c.isVerified &&
              !c.speciesMatch &&
              l.species != 'other') ...[
            const SizedBox(height: 12),
            Text(
              'The AI is not sure this is ${fishName(l.species, l.speciesName)}.',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: context.amberTone.fg,
              ),
            ),
          ],
          if (c != null && c.isVerified || p != null) ...[
            const SizedBox(height: 10),
            if (c != null && c.isVerified) ...[
              DetailRow(
                'Fish seen',
                '${fishName(c.unknownSpecies ? null : c.species, c.speciesName)}'
                    '${c.unknownSpecies ? '' : ', ${c.speciesConfidence.round()}% sure'}',
              ),
              DetailRow('Checked', timeAgo(c.checkedAt)),
            ],
            if (p != null)
              DetailRow('Fair price', 'Rs ${p.fairMin} – ${p.fairMax}'),
          ],
          // Always available to everyone (buyers too), even after a check;
          // sellers cannot turn it off.
          if (l.status == 'active' || l.isMine) ...[
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: _busy ? null : _verify,
              icon: _busy
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.auto_awesome_rounded, size: 20),
              label: Text(
                _busy
                    ? 'Checking…'
                    : !l.isMine
                    ? 'Check it myself'
                    : c != null
                    ? 'Check again'
                    : 'Check with AI',
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _sellerSection(MarketListing l) {
    return SoftCard(
      onTap: l.fromShop
          ? () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ShopView(shopId: l.shopId!)),
            )
          : null,
      child: Row(
        children: [
          IconTile(
            l.fromShop ? Icons.storefront_rounded : Icons.person_rounded,
            context.tealTone,
            size: 46,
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
                        l.sellerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: context.textColor,
                        ),
                      ),
                    ),
                    if (l.fromShop) ...[
                      const SizedBox(width: 5),
                      const VerifiedShopIcon(),
                    ],
                  ],
                ),
                Text(
                  l.fromShop ? 'Approved shop' : 'Seller',
                  style: TextStyle(fontSize: 13, color: context.mutedText),
                ),
              ],
            ),
          ),
          if (l.fromShop)
            Icon(Icons.chevron_right_rounded, color: context.mutedText),
        ],
      ),
    );
  }

  Widget _contact(MarketListing l) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ContactButtons(
          phone: l.phone,
          whatsapp: l.whatsapp,
          isDemo: l.isDemo,
          name: l.sellerName,
          message:
              'Hi, I saw your ${fishName(l.species, l.speciesName)} (Rs. ${l.pricePerKg}/kg) on Fish Fresh. Is it still available?',
        ),
        const SizedBox(height: 6),
        if (!l.isDemo) // starter shops have placeholder numbers
          Center(
            child: Text(
              l.phone,
              style: TextStyle(fontSize: 12, color: context.mutedText),
            ),
          ),
      ],
    );
  }

  Widget _ownerActions(MarketListing l) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        if (l.status == 'active')
          OutlinedButton.icon(
            onPressed: _busy ? null : () => _setStatus('sold'),
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Mark as sold'),
          )
        else
          OutlinedButton.icon(
            onPressed: _busy ? null : () => _setStatus('active'),
            icon: const Icon(Icons.refresh),
            label: const Text('List again'),
          ),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: spoiledColor(context),
          ),
          onPressed: _busy ? null : () => _setStatus('removed'),
          icon: const Icon(Icons.delete_outline),
          label: const Text('Remove'),
        ),
      ],
    );
  }
}

/// Shown after the seller's AI check: the badge the listing just got.
void showAiResultDialog(BuildContext context, AiCheck? c) {
  if (c == null) return;
  final ok = c.isFresh;
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: Icon(
        !c.isVerified
            ? Icons.block
            : (ok ? Icons.verified : Icons.warning_amber_rounded),
        size: 44,
        color: !c.isVerified
            ? ctx.mutedText
            : (ok ? freshColor(ctx) : spoiledColor(ctx)),
      ),
      title: Text(
        !c.isVerified
            ? 'No fish found'
            : ok
            ? 'Your fish is fresh'
            : 'Looks spoiled',
      ),
      content: Text(
        !c.isVerified
            ? 'Use a close, clear photo of the whole fish and try again.'
            : ok
            ? 'Buyers now see the Fresh badge on your listing.'
            : 'Buyers will see this on your listing.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
