import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../scan/result_view.dart';
import 'market_widgets.dart';
import 'shop_view.dart';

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
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved
                ? 'Saved to your scan history. The listing is not changed.'
                : 'Log in to keep your checks in your scan history.',
          ),
        ),
      );
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultView(result: scan, imageBytes: photo),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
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
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l;
    return Scaffold(
      appBar: AppBar(title: Text(l?.speciesName ?? 'Listing')),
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
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        height: 260,
                        color: Colors.black,
                        child: ListingPhoto(l, fit: BoxFit.contain),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _header(l),
                    const SizedBox(height: 14),
                    _aiSection(l),
                    const SizedBox(height: 14),
                    _sellerSection(l),
                    if (l.description.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text(
                        'About this fish',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: context.headingColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l.description,
                        style: TextStyle(
                          color: context.textColor,
                          height: 1.35,
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    if (l.isMine) _ownerActions(l) else _contact(l),
                  ],
                ),
              ),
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
              child: Text(
                l.speciesName,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: context.textColor,
                ),
              ),
            ),
            Text(
              'Rs. ${l.pricePerKg}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: context.headingColor,
              ),
            ),
            Text(' /kg', style: TextStyle(color: context.mutedText)),
          ],
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (l.featured) const FeaturedRibbon(),
            PriceTagChip(p),
            Text(
              '${formatKg(l.quantityKg)} kg available · ${l.area.isEmpty ? '' : '${l.area}, '}${l.city}',
              style: TextStyle(fontSize: 12, color: context.mutedText),
            ),
          ],
        ),
        if (p != null) ...[
          const SizedBox(height: 6),
          Text(
            'Fair range today: Rs. ${p.fairMin} – ${p.fairMax} /kg (${l.city} market ≈ Rs. ${p.marketPrice})',
            style: TextStyle(fontSize: 12, color: context.mutedText),
          ),
        ],
        if (l.status != 'active') ...[
          const SizedBox(height: 8),
          Text(
            'This listing is ${l.status}.',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: spoiledColor(context),
            ),
          ),
        ],
      ],
    );
  }

  Widget _aiSection(MarketListing l) {
    final c = l.aiCheck;
    final Widget body;
    if (c == null) {
      body = Text(
        l.isMine
            ? 'Verify this fish with our AI: it checks the species and freshness from your photo and adds a badge buyers trust.'
            : "The seller has not verified this fish yet. Check it yourself: our AI scans the seller's photo for species and freshness. Only you see the result, and it is saved in your scan history.",
        style: TextStyle(color: context.textColor, fontSize: 13),
      );
    } else if (!c.isVerified) {
      body = Text(
        c.message.isEmpty
            ? 'Our AI could not find a clear whole fish in this photo.'
            : c.message,
        style: TextStyle(color: context.textColor, fontSize: 13),
      );
    } else {
      final color = c.isFresh ? freshColor(context) : spoiledColor(context);
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                c.isFresh ? 'Fresh' : 'Spoiled',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const Spacer(),
              Text(
                '${c.freshScore.round()}% fresh',
                style: TextStyle(fontWeight: FontWeight.bold, color: color),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: c.freshScore / 100,
              minHeight: 8,
              color: color,
              backgroundColor: context.subtleFill,
            ),
          ),
          const SizedBox(height: 10),
          _row(
            Icons.set_meal,
            'Species seen by AI',
            '${c.speciesName}${c.unknownSpecies ? '' : ' (${c.speciesConfidence.round()}%)'}',
          ),
          if (c.qualityGrade.isNotEmpty)
            _row(Icons.grade_outlined, 'Quality grade', c.qualityGrade),
          if (c.shelfLifeDays != null && c.isFresh)
            _row(
              Icons.ac_unit,
              'Shelf life in fridge',
              '≈ ${c.shelfLifeDays!.toStringAsFixed(1)} days',
            ),
          _row(Icons.schedule, 'Checked', timeAgo(c.checkedAt)),
          if (!c.speciesMatch && l.species != 'other')
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Note: the AI did not confirm this is ${l.speciesName}.',
                style: TextStyle(
                  fontSize: 12,
                  color: context.isDark
                      ? const Color(0xFFFFB74D)
                      : AppTheme.warningOrange,
                ),
              ),
            ),
        ],
      );
    }
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: context.accentColor, size: 20),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Fish Fresh AI check',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: context.headingColor,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Flexible(child: AiBadge(c)),
            ],
          ),
          const SizedBox(height: 10),
          body,
          // Always available to everyone (buyers too), even after a check;
          // sellers cannot turn it off.
          if (l.status == 'active' || l.isMine) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _busy ? null : _verify,
                icon: _busy
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.auto_awesome),
                label: Text(
                  _busy
                      ? 'Fish Fresh AI is checking…'
                      : !l.isMine
                      ? 'Check this fish yourself with AI'
                      : c != null
                      ? 'Check again with Fish Fresh AI'
                      : 'Verify freshness with AI',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _row(IconData icon, String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        Icon(icon, size: 16, color: context.mutedText),
        const SizedBox(width: 8),
        Text(label, style: TextStyle(fontSize: 13, color: context.mutedText)),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: context.textColor,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _sellerSection(MarketListing l) {
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: context.accentColor.withValues(alpha: 0.15),
          child: Icon(
            l.fromShop ? Icons.storefront : Icons.person,
            color: context.accentColor,
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: Text(l.sellerName, overflow: TextOverflow.ellipsis),
            ),
            if (l.fromShop) ...[
              const SizedBox(width: 4),
              const VerifiedShopIcon(),
            ],
          ],
        ),
        subtitle: Text(
          l.fromShop
              ? 'Approved shop · tap to visit'
              : 'Individual seller (not a registered shop)',
        ),
        trailing: l.fromShop ? const Icon(Icons.chevron_right) : null,
        onTap: l.fromShop
            ? () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ShopView(shopId: l.shopId!)),
              )
            : null,
      ),
    );
  }

  Widget _contact(MarketListing l) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Contact the seller',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: context.headingColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Agree the price, pickup or delivery directly with the seller.',
          style: TextStyle(fontSize: 12, color: context.mutedText),
        ),
        const SizedBox(height: 10),
        ContactButtons(
          phone: l.phone,
          whatsapp: l.whatsapp,
          isDemo: l.isDemo,
          name: l.sellerName,
          message:
              'Hi, I saw your ${l.speciesName} (Rs. ${l.pricePerKg}/kg) on Fish Fresh. Is it still available?',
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
            ? 'Verified fresh: ${c.freshScore.round()}%'
            : 'AI says: spoiled',
      ),
      content: Text(
        !c.isVerified
            ? 'Our AI could not see a clear whole fish. Upload a close-up photo of the whole raw fish and check again.'
            : '${c.speciesName}${c.unknownSpecies ? '' : ' (${c.speciesConfidence.round()}% sure)'} · ${c.qualityGrade}.'
                  '${ok ? '\nBuyers will see the "AI Fresh" badge on your listing.' : '\nBuyers will see this result on your listing.'}',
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
