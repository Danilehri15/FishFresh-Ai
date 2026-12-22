import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../data/models/admin_models.dart';
import '../../../data/models/market_models.dart';
import '../../../data/services/admin_api_service.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import '../marketplace/listing_detail_view.dart';
import '../marketplace/market_widgets.dart';
import 'admin_widgets.dart';
import '../../core/top_toast.dart';

/// Admin "Market" tab: approve shops, moderate listings, manage starter shops.
class AdminMarketTab extends StatefulWidget {
  final VoidCallback onAuthError;
  const AdminMarketTab({super.key, required this.onAuthError});

  @override
  State<AdminMarketTab> createState() => _AdminMarketTabState();
}

class _AdminMarketTabState extends State<AdminMarketTab>
    with AutomaticKeepAliveClientMixin {
  final _api = AdminApiService.instance;
  MarketAdminStats? _stats;
  List<MarketShop> _shops = [];
  List<(MarketListing, String)> _listings = [];
  PriceIndexStatus? _prices;
  String? _error;
  String? _busy;
  bool _showListings = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final (stats, shops) = await _api.fetchMarketShops();
      final listings = await _api.fetchMarketListings();
      PriceIndexStatus? prices;
      try {
        prices = await _api.fetchPriceIndex();
      } on AdminApiException catch (e) {
        // An older server has no price index: just hide the card.
        if (e.isAuthError) rethrow;
      }
      if (!mounted) return;
      setState(() {
        _stats = stats;
        _shops = shops;
        _listings = listings;
        _prices = prices;
        _error = null;
      });
    } on AdminApiException catch (e) {
      if (e.isAuthError) return widget.onAuthError();
      if (mounted) setState(() => _error = e.message);
    }
  }

  Future<void> _act(
    String key,
    Future<void> Function() action,
    String done,
  ) async {
    setState(() => _busy = key);
    try {
      await action();
      await _load();
      if (mounted) {
        showTopToast(context, done, kind: ToastKind.success);
      }
    } on AdminApiException catch (e) {
      if (mounted) {
        showTopToast(context, e.message, kind: ToastKind.error);
      }
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<String?> _askReason(String title) {
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          maxLength: 200,
          decoration: const InputDecoration(
            labelText: 'Reason shown to the seller',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  Future<bool> _confirm(String title, String body) async =>
      await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Yes'),
            ),
          ],
        ),
      ) ??
      false;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final s = _stats;
    if (s == null) {
      return Center(
        child: _error == null
            ? const CircularProgressIndicator()
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_error!, textAlign: TextAlign.center),
                  const SizedBox(height: 10),
                  OutlinedButton(onPressed: _load, child: const Text('Retry')),
                ],
              ),
      );
    }
    final pending = _shops.where((x) => x.status == 'pending').toList();
    final others = _shops.where((x) => x.status != 'pending').toList();
    final tiles = [
      StatTile(
        label: 'Shops awaiting approval',
        value: '${s.pendingShops}',
        icon: Icons.hourglass_top,
      ),
      StatTile(
        label: 'Approved shops',
        value: '${s.approvedShops}',
        icon: Icons.storefront,
        sub: '${s.demoShops} starter',
      ),
      StatTile(
        label: 'Active listings',
        value: '${s.activeListings}',
        icon: Icons.set_meal,
      ),
      StatTile(
        label: 'AI-verified listings',
        value: '${s.aiVerifiedListings}',
        icon: Icons.verified,
        sub: s.activeListings == 0
            ? '—'
            : '${(s.aiVerifiedListings * 100 / s.activeListings).round()}% of active',
      ),
      StatTile(
        label: 'Real sellers',
        value: '${s.sellers}',
        icon: Icons.person_pin_circle_outlined,
      ),
    ];

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LayoutBuilder(
            builder: (context, c) {
              final cols = c.maxWidth > 900
                  ? 5
                  : c.maxWidth > 560
                  ? 3
                  : 2;
              return GridView.count(
                crossAxisCount: cols,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: cols == 2 ? 1.45 : 1.6,
                children: tiles,
              );
            },
          ),
          const SizedBox(height: 18),
          _title('Shop applications (${pending.length})', Icons.hourglass_top),
          if (pending.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'No shops waiting for approval.',
                style: TextStyle(color: context.mutedText),
              ),
            )
          else
            for (final shop in pending) _shopTile(shop),
          const SizedBox(height: 18),
          _title('All shops (${others.length})', Icons.storefront),
          for (final shop in others) _shopTile(shop),
          const SizedBox(height: 18),
          InkWell(
            onTap: () => setState(() => _showListings = !_showListings),
            child: Row(
              children: [
                Expanded(
                  child: _title(
                    'Listings (${_listings.length})',
                    Icons.set_meal,
                  ),
                ),
                Icon(
                  _showListings ? Icons.expand_less : Icons.expand_more,
                  color: context.mutedText,
                ),
              ],
            ),
          ),
          if (_showListings)
            for (final (l, owner) in _listings) _listingTile(l, owner),
          const SizedBox(height: 18),
          _title('Fish price index', Icons.query_stats),
          _priceIndexCard(),
          const SizedBox(height: 18),
          _title('Starter shops', Icons.storefront_outlined),
          Text(
            '11 starter shops in Islamabad with 23 listings, so the market looks alive. '
            'Their phone numbers are placeholders.',
            style: TextStyle(fontSize: 12, color: context.mutedText),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: _busy != null
                    ? null
                    : () async {
                        if (await _confirm(
                          'Reset starter shops?',
                          'Re-creates the 11 Islamabad starter shops and their listings.',
                        )) {
                          _act(
                            'starter',
                            () => _api.demoData('reset'),
                            'Starter shops reset',
                          );
                        }
                      },
                icon: const Icon(Icons.refresh),
                label: const Text('Reset starter shops'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: spoiledColor(context),
                ),
                onPressed: _busy != null
                    ? null
                    : () async {
                        if (await _confirm(
                          'Remove starter shops?',
                          'Deletes the starter shops and their listings. Real sellers are not affected.',
                        )) {
                          _act(
                            'starter',
                            () => _api.demoData('remove'),
                            'Starter shops removed',
                          );
                        }
                      },
                icon: const Icon(Icons.delete_outline),
                label: const Text('Remove starter shops'),
              ),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // ---------- fish price index (Pakistan Bureau of Statistics) ----------

  static String _when(String? iso) {
    final t = iso == null ? null : DateTime.tryParse(iso)?.toLocal();
    if (t == null) return 'never';
    const m = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    String two(int v) => v.toString().padLeft(2, '0');
    return '${t.day} ${m[t.month - 1]} ${t.year}, ${two(t.hour)}:${two(t.minute)}';
  }

  Future<void> _checkPbs() async {
    setState(() => _busy = 'prices');
    try {
      final st = await _api.refreshPriceIndex();
      if (!mounted) return;
      setState(() => _prices = st);
      showTopToast(
        context,
        st.message,
        kind: st.lastOk == false ? ToastKind.error : ToastKind.success,
      );
    } on AdminApiException catch (e) {
      if (e.isAuthError) return widget.onAuthError();
      if (mounted) showTopToast(context, e.message, kind: ToastKind.error);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _enterByHand() async {
    final p = _prices;
    var y = DateTime.now().year, mo = DateTime.now().month;
    if (p != null && p.month.length == 7) {
      y = int.parse(p.month.substring(0, 4));
      mo = int.parse(p.month.substring(5)) + 1;
      if (mo == 13) {
        mo = 1;
        y++;
      }
    }
    final monthCtrl = TextEditingController(
      text: '$y-${mo.toString().padLeft(2, '0')}',
    );
    final cityCtrl = TextEditingController();
    final wholesaleCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Enter fish index by hand'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Use this only if the automatic PBS check fails. Copy the numbers '
                'from the PBS "Monthly Review on Price Indices": Annexure A, line '
                '"Fish" (city), and Annexure C, line "Fish Live Fresh or Chilled" (wholesale).',
                style: TextStyle(fontSize: 12, color: context.mutedText),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: monthCtrl,
                decoration: const InputDecoration(
                  labelText: 'Month (YYYY-MM)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: cityCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'City fish index (e.g. 223.90)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: wholesaleCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Wholesale fish index (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final city = double.tryParse(cityCtrl.text.trim());
    final wholesaleText = wholesaleCtrl.text.trim();
    final wholesale = wholesaleText.isEmpty
        ? null
        : double.tryParse(wholesaleText);
    if (city == null || (wholesaleText.isNotEmpty && wholesale == null)) {
      showTopToast(
        context,
        'Please enter the index as a number, e.g. 223.90.',
        kind: ToastKind.error,
      );
      return;
    }
    setState(() => _busy = 'prices');
    try {
      final st = await _api.setPriceIndex(
        monthCtrl.text.trim(),
        city,
        wholesale,
      );
      if (!mounted) return;
      setState(() => _prices = st);
      showTopToast(
        context,
        'Prices now use the ${st.monthLabel} index',
        kind: ToastKind.success,
      );
    } on AdminApiException catch (e) {
      if (e.isAuthError) return widget.onAuthError();
      if (mounted) showTopToast(context, e.message, kind: ToastKind.error);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Widget _priceIndexCard() {
    final p = _prices;
    if (p == null) {
      return Text(
        'Not available on this server yet (deploy the latest backend).',
        style: TextStyle(fontSize: 12, color: context.mutedText),
      );
    }
    final failed = p.lastOk == false;
    final statusColor = failed ? spoiledColor(context) : AppTheme.freshGreen;
    final from = p.source == 'manual'
        ? 'typed in by ${p.enteredBy ?? 'an admin'}'
        : 'read from PBS';
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'In use: ${p.monthLabel} ($from)',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'City index ${p.cityIndex.toStringAsFixed(2)}'
              '${p.wholesaleIndex == null ? '' : '  ·  Wholesale index ${p.wholesaleIndex!.toStringAsFixed(2)}'}',
              style: TextStyle(fontSize: 12, color: context.mutedText),
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  p.lastOk == null
                      ? Icons.schedule
                      : failed
                      ? Icons.error_outline
                      : Icons.check_circle_outline,
                  size: 18,
                  color: p.lastOk == null ? context.mutedText : statusColor,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${p.message}\nLast check: ${_when(p.lastCheckAt)}'
                    '${p.checking ? ' (checking now...)' : ''}',
                    style: TextStyle(
                      fontSize: 12,
                      color: failed ? statusColor : null,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Prices = base price x (index now / ${p.baseMonth} index). '
              'The server checks the PBS website once a day and reads each new monthly report by itself.',
              style: TextStyle(fontSize: 11, color: context.mutedText),
            ),
            if (p.history.length > 1) ...[
              const SizedBox(height: 8),
              Text(
                'Months saved: ${p.history.map((h) => '${h.monthLabel} ${h.cityIndex.toStringAsFixed(1)}${h.source == 'manual' ? ' (by hand)' : ''}').join(', ')}',
                style: TextStyle(fontSize: 11, color: context.mutedText),
              ),
            ],
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: _busy != null ? null : _checkPbs,
                  icon: _busy == 'prices'
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.sync),
                  label: const Text('Check PBS now'),
                ),
                OutlinedButton.icon(
                  onPressed: _busy != null ? null : _enterByHand,
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Enter by hand'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _title(String text, IconData icon) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Icon(icon, size: 20, color: context.headingColor),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: context.headingColor,
          ),
        ),
      ],
    ),
  );

  Widget _shopTile(MarketShop shop) {
    final busy = _busy == shop.id;
    final statusColor = switch (shop.status) {
      'approved' => freshColor(context),
      'pending' =>
        context.isDark ? const Color(0xFFFFB74D) : AppTheme.warningOrange,
      _ => spoiledColor(context),
    };
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.storefront,
                  color: shop.premium ? goldColor : context.accentColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    shop.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: context.textColor,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    shop.status.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${shop.area}, ${shop.city} · ${shop.phone} · ${shop.activeListings} listings'
              '${shop.isDemo ? ' · starter shop' : ' · ${shop.ownerName} (${shop.ownerEmail})'}',
              style: TextStyle(fontSize: 12, color: context.mutedText),
            ),
            if (shop.description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  shop.description,
                  style: TextStyle(fontSize: 12, color: context.textColor),
                ),
              ),
            if (shop.rejectReason.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'Reason: ${shop.rejectReason}',
                  style: TextStyle(fontSize: 12, color: statusColor),
                ),
              ),
            if (!shop.isDemo)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  children: [
                    Icon(
                      shop.hasCnic ? Icons.badge : Icons.report_gmailerrorred,
                      size: 16,
                      color: shop.hasCnic
                          ? freshColor(context)
                          : spoiledColor(context),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      shop.hasCnic
                          ? 'CNIC on file (front + back)'
                          : 'CNIC missing',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: shop.hasCnic
                            ? freshColor(context)
                            : spoiledColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 6),
            if (busy)
              const LinearProgressIndicator()
            else
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  if (shop.cnicSides.isNotEmpty)
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                      ),
                      onPressed: () => showDialog<void>(
                        context: context,
                        builder: (_) => _CnicDialog(shop: shop),
                      ),
                      icon: const Icon(Icons.badge_outlined, size: 18),
                      label: const Text('View CNIC'),
                    ),
                  if (shop.status != 'approved')
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                      ),
                      onPressed: () => _act(
                        shop.id,
                        () => _api.setShopStatus(shop.id, 'approved'),
                        '${shop.name} approved',
                      ),
                      icon: const Icon(Icons.check, size: 18),
                      label: Text(
                        shop.status == 'pending' ? 'Approve' : 'Re-approve',
                      ),
                    ),
                  if (shop.status == 'pending')
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        foregroundColor: spoiledColor(context),
                      ),
                      onPressed: () async {
                        final r = await _askReason('Reject ${shop.name}?');
                        if (r != null) {
                          _act(
                            shop.id,
                            () => _api.setShopStatus(
                              shop.id,
                              'rejected',
                              reason: r,
                            ),
                            'Rejected',
                          );
                        }
                      },
                      icon: const Icon(Icons.close, size: 18),
                      label: const Text('Reject'),
                    ),
                  if (shop.status == 'approved')
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        foregroundColor: spoiledColor(context),
                      ),
                      onPressed: () async {
                        final r = await _askReason('Suspend ${shop.name}?');
                        if (r != null) {
                          _act(
                            shop.id,
                            () => _api.setShopStatus(
                              shop.id,
                              'suspended',
                              reason: r,
                            ),
                            'Suspended',
                          );
                        }
                      },
                      icon: const Icon(Icons.pause, size: 18),
                      label: const Text('Suspend'),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _listingTile(MarketListing l, String owner) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(width: 52, height: 52, child: ListingPhoto(l)),
        ),
        title: Text(
          '${fishName(l.species, l.speciesName)} · Rs. ${l.pricePerKg}/kg',
        ),
        subtitle: Text(
          '${l.sellerName} · ${l.city} · ${l.status}${owner.isEmpty ? '' : ' · $owner'}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        isThreeLine: false,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ListingDetailView(listingId: l.id)),
        ),
        trailing: _busy == l.id
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AiBadge(l.aiCheck),
                  IconButton(
                    tooltip: 'Remove listing',
                    icon: Icon(
                      Icons.delete_outline,
                      color: spoiledColor(context),
                    ),
                    onPressed: () async {
                      if (await _confirm(
                        'Remove this listing?',
                        'Buyers will no longer see it.',
                      )) {
                        _act(
                          l.id,
                          () => _api.removeListing(l.id),
                          'Listing removed',
                        );
                      }
                    },
                  ),
                ],
              ),
      ),
    );
  }
}

/// Shows a shop owner's CNIC (front + back), fetched with the admin token.
/// The server decrypts it only for admins and logs every view.
class _CnicDialog extends StatelessWidget {
  final MarketShop shop;
  const _CnicDialog({required this.shop});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.badge, color: context.accentColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'CNIC: ${shop.ownerName.isEmpty ? shop.name : shop.ownerName}',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: context.headingColor,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              Text(
                '${shop.ownerEmail} · shop "${shop.name}". Confidential: use only to verify the owner.',
                style: TextStyle(fontSize: 12, color: context.mutedText),
              ),
              const SizedBox(height: 12),
              for (final side in const ['front', 'back']) ...[
                Text(
                  side == 'front' ? 'Front side' : 'Back side',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: context.textColor,
                  ),
                ),
                const SizedBox(height: 6),
                _CnicImage(shopId: shop.id, side: side),
                const SizedBox(height: 14),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CnicImage extends StatefulWidget {
  final String shopId;
  final String side;
  const _CnicImage({required this.shopId, required this.side});

  @override
  State<_CnicImage> createState() => _CnicImageState();
}

class _CnicImageState extends State<_CnicImage> {
  late final Future<Uint8List> _bytes = AdminApiService.instance.fetchCnic(
    widget.shopId,
    widget.side,
  );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 260,
        width: double.infinity,
        color: Colors.black,
        child: FutureBuilder<Uint8List>(
          future: _bytes,
          builder: (context, snap) {
            if (snap.hasError) {
              return Center(
                child: Text(
                  '${snap.error}',
                  style: const TextStyle(color: Colors.white70),
                ),
              );
            }
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            // Pinch / scroll to zoom in on the card details.
            return InteractiveViewer(
              maxScale: 5,
              child: Image.memory(snap.data!, fit: BoxFit.contain),
            );
          },
        ),
      ),
    );
  }
}
