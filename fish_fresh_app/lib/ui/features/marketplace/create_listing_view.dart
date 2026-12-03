import 'dart:typed_data';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../scan/fish_scan_overlay.dart';
import 'listing_detail_view.dart';
import 'market_widgets.dart';
import 'shop_apply_view.dart';
import '../../core/crop_photo_view.dart';
import '../../core/top_toast.dart';

class CreateListingView extends StatefulWidget {
  const CreateListingView({super.key});

  @override
  State<CreateListingView> createState() => _CreateListingViewState();
}

class _CreateListingViewState extends State<CreateListingView> {
  final _form = GlobalKey<FormState>();
  final _price = TextEditingController();
  final _qty = TextEditingController();
  final _desc = TextEditingController();
  final _picker = ImagePicker();

  Uint8List? _photo;
  Uint8List? _original; // before cropping, so the seller can crop again
  String _filename = 'fish.jpg';
  String _species = 'rohu';
  bool _verifyWithAi = true;
  bool _top = false; // Premium: one of the 2 Top listings
  bool _sending = false;
  String? _error;

  // Only approved shops can list: check the user's shop before showing the form.
  MyMarket? _mine;
  String? _gateError;

  @override
  void initState() {
    super.initState();
    _checkShop();
  }

  Future<void> _checkShop() async {
    setState(() => _gateError = null);
    try {
      final mine = await MarketplaceApiService.instance.fetchMine(
        context.read<AppStateProvider>().userId,
      );
      if (!mounted) return;
      setState(() => _mine = mine);
    } catch (e) {
      if (mounted) setState(() => _gateError = '$e');
    }
  }

  @override
  void dispose() {
    for (final c in [_price, _qty, _desc]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pick(ImageSource src) async {
    try {
      final f = await _picker.pickImage(
        source: src,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 88,
      );
      if (f == null) return;
      final bytes = await f.readAsBytes();
      if (!mounted) return;
      final cropped = await cropPhoto(context, bytes, title: 'Crop fish photo');
      if (cropped == null || !mounted) return; // closed the crop screen
      setState(() {
        _original = bytes;
        _photo = cropped;
        _filename = f.name;
      });
    } catch (e) {
      if (mounted) {
        showTopToast(context, 'Could not open photo: $e', kind: ToastKind.error);
      }
    }
  }

  Future<void> _recrop() async {
    final original = _original;
    if (original == null) return;
    final cropped = await cropPhoto(context, original, title: 'Crop fish photo');
    if (cropped != null && mounted) setState(() => _photo = cropped);
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (_photo == null) {
      setState(() => _error = 'Please add a photo of the fish.');
      return;
    }
    if (!_form.currentState!.validate()) return;
    setState(() => _sending = true);
    try {
      final listing = await MarketplaceApiService.instance.createListing(
        userId: context.read<AppStateProvider>().userId,
        species: _species,
        pricePerKg: int.parse(_price.text.trim()),
        quantityKg: double.parse(_qty.text.trim()),
        description: _desc.text.trim(),
        verifyWithAi: _verifyWithAi,
        top: _top,
        photo: _photo!,
        filename: _filename,
      );
      if (!mounted) return;
      if (_verifyWithAi) showAiResultDialog(context, listing.aiCheck);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ListingDetailView(listingId: listing.id),
        ),
        result: true,
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = '$e';
          _sending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // The server's view of the plan (premium status can change after login).
    final premium =
        _mine?.limits.premium ??
        (context.watch<AppStateProvider>().subscription?.isPremium ?? false);
    if (_mine == null || !_mine!.canList) {
      return Scaffold(
        appBar: AppBar(title: const Text('Sell Fish')),
        body: _gate(),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text('Sell Fish · ${_mine!.shop!.name}')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Form(
            key: _form,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
              children: [
                _shopInfo(_mine!.shop!),
                const SizedBox(height: 14),
                _photoBox(),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _sending
                            ? null
                            : () => _pick(ImageSource.camera),
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Camera'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _sending
                            ? null
                            : () => _pick(ImageSource.gallery),
                        icon: const Icon(Icons.photo_library),
                        label: const Text('Gallery'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _aiSwitch(),
                if (_mine!.limits.premium) ...[
                  const SizedBox(height: 10),
                  _topSwitch(_mine!.limits),
                ],
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _species,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Fish',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final e in marketSpecies.entries)
                      DropdownMenuItem(value: e.key, child: Text(e.value)),
                  ],
                  onChanged: _sending
                      ? null
                      : (v) => setState(() => _species = v!),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _price,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Price per kg',
                          prefixText: 'Rs. ',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          final n = int.tryParse((v ?? '').trim());
                          if (n == null) return 'Enter a price';
                          if (n < 50 || n > 20000) return 'Rs. 50 – 20,000';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _qty,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Quantity',
                          suffixText: 'kg',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          final n = double.tryParse((v ?? '').trim());
                          if (n == null) return 'Enter kg';
                          if (n < 0.5 || n > 2000) return '0.5 – 2,000 kg';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _desc,
                  maxLines: 3,
                  maxLength: 300,
                  decoration: const InputDecoration(
                    labelText: 'Description (optional)',
                    hintText: 'Size, catch time, cleaning…',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                _plan(premium),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: spoiledColor(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: _sending ? null : _submit,
                    icon: _sending
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.publish),
                    label: Text(
                      _sending
                          ? (_verifyWithAi
                                ? 'Posting & checking with AI…'
                                : 'Posting…')
                          : 'Post listing',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _photoBox() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          color: context.surfaceColor,
          border: Border.all(color: context.borderColor),
          borderRadius: BorderRadius.circular(16),
        ),
        child: _photo == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    size: 46,
                    color: context.mutedText,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add a clear photo of the whole raw fish',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: context.mutedText,
                    ),
                  ),
                ],
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Image.memory(_photo!, fit: BoxFit.cover),
                  ),
                  ColoredBox(color: Colors.black.withValues(alpha: 0.25)),
                  Image.memory(_photo!, fit: BoxFit.contain),
                  if (_sending && _verifyWithAi) const FishScanOverlay(),
                  if (!_sending)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: IconButton.filled(
                        tooltip: 'Crop',
                        style: IconButton.styleFrom(backgroundColor: Colors.black54),
                        icon: const Icon(Icons.crop_rounded, color: Colors.white, size: 18),
                        onPressed: _recrop,
                      ),
                    ),
                ],
              ),
      ),
    );
  }

  Widget _aiSwitch() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.accentColor.withValues(alpha: 0.16),
            const Color(0xFF6A1B9A).withValues(alpha: 0.12),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.accentColor.withValues(alpha: 0.4)),
      ),
      child: SwitchListTile(
        value: _verifyWithAi,
        onChanged: _sending ? null : (v) => setState(() => _verifyWithAi = v),
        secondary: Icon(
          Icons.auto_awesome,
          color: context.accentColor,
          size: 30,
        ),
        title: Text(
          'Verify freshness with Fish Fresh AI',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: context.headingColor,
          ),
        ),
        subtitle: Text(
          'Our AI scans your photo for species and freshness and adds an "AI Fresh" badge buyers trust.',
          style: TextStyle(fontSize: 12, color: context.textColor),
        ),
      ),
    );
  }

  Widget _topSwitch(SellerLimits lim) {
    final available = lim.canAddTop;
    return Container(
      decoration: BoxDecoration(
        color: goldColor.withValues(alpha: context.isDark ? 0.18 : 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: goldColor.withValues(alpha: 0.5)),
      ),
      child: SwitchListTile(
        value: _top && available,
        onChanged: _sending || !available
            ? null
            : (v) => setState(() => _top = v),
        secondary: const Icon(Icons.star, color: goldColor, size: 30),
        title: Text(
          'Make this a Top listing',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: context.textColor,
          ),
        ),
        subtitle: Text(
          available
              ? 'Shown first in the market with a Top badge. ${lim.top} of ${lim.maxTop} used.'
              : 'You are using both Top listings. Remove Top from one in My Shop & Listings first.',
          style: TextStyle(fontSize: 12, color: context.mutedText),
        ),
      ),
    );
  }

  Widget _plan(bool premium) {
    final lim = _mine?.limits;
    final text = premium
        ? 'Premium: unlimited listings, each live 7 days, and up to 2 Top listings.'
        : 'Free: ${lim == null ? '' : '${lim.active} of '}3 active listings, each live 3 days. '
              'Premium shops get unlimited listings, 7 days, and 2 Top listings.';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          premium ? Icons.workspace_premium : Icons.info_outline,
          size: 18,
          color: premium ? goldColor : context.mutedText,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 12, color: context.mutedText),
          ),
        ),
      ],
    );
  }

  /// Who the listing is posted as: the approved shop's details (not editable here).
  Widget _shopInfo(MarketShop shop) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.borderColor),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: context.accentColor.withValues(alpha: 0.15),
            child: Icon(Icons.storefront, color: context.accentColor),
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
                        'Listing as ${shop.name}',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: context.textColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const VerifiedShopIcon(),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${shop.area}, ${shop.city} · ${shop.phone}${shop.whatsapp ? ' · WhatsApp' : ''}',
                  style: TextStyle(fontSize: 12, color: context.mutedText),
                ),
                Text(
                  'Buyers contact your shop with these details.',
                  style: TextStyle(fontSize: 11, color: context.mutedText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Shown instead of the form until the user's shop is approved.
  Widget _gate() {
    if (_gateError != null) {
      return Center(
        child: MarketEmpty(
          icon: Icons.cloud_off,
          title: 'Could not check your shop',
          body: _gateError!,
          action: OutlinedButton(
            onPressed: _checkShop,
            child: const Text('Try again'),
          ),
        ),
      );
    }
    final mine = _mine;
    if (mine == null) return const Center(child: CircularProgressIndicator());

    final shop = mine.shop;
    Future<void> openApply() async {
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ShopApplyView(existing: shop)),
      );
      _checkShop();
    }

    final (
      IconData icon,
      String title,
      String body,
      Widget? action,
    ) = switch (shop?.status) {
      null => (
        Icons.add_business,
        'Open a shop to start selling',
        'On Fish Fresh only approved fish shops can list fish. Apply with your shop details '
            'and CNIC. Once an admin approves your shop, you can post fish right away.',
        FilledButton.icon(
          onPressed: openApply,
          icon: const Icon(Icons.storefront),
          label: const Text('Open a shop'),
        ),
      ),
      'pending' => (
        Icons.hourglass_top,
        '${shop!.name} is waiting for approval',
        'An admin is reviewing your shop. You can post fish as soon as it is approved.',
        OutlinedButton.icon(
          onPressed: _checkShop,
          icon: const Icon(Icons.refresh),
          label: const Text('Check again'),
        ),
      ),
      'rejected' => (
        Icons.cancel_outlined,
        'Your shop was not approved',
        shop!.rejectReason.isEmpty
            ? 'Update your shop details and apply again.'
            : 'Reason: ${shop.rejectReason}\nUpdate your details and apply again.',
        FilledButton(onPressed: openApply, child: const Text('Apply again')),
      ),
      _ => (
        Icons.pause_circle_outline,
        '${shop!.name} is suspended',
        shop.rejectReason.isEmpty
            ? 'Your shop cannot list fish right now. Please contact Fish Fresh support.'
            : 'Reason: ${shop.rejectReason}',
        null,
      ),
    };
    return Center(
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: MarketEmpty(
            icon: icon,
            title: title,
            body: body,
            action: action,
          ),
        ),
      ),
    );
  }
}
