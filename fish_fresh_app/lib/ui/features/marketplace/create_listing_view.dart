import 'dart:typed_data';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import '../scan/fish_scan_overlay.dart';
import 'listing_detail_view.dart';
import 'market_widgets.dart';
import 'shop_apply_view.dart';
import '../../core/camera_capture_view.dart';
import '../../core/crop_loader.dart';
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
      if (src == ImageSource.camera) {
        // Our own camera: goes straight to the crop screen.
        final photo = await takePhotoAndCrop(context, title: 'Crop fish photo');
        if (photo == null || !mounted) return;
        setState(() {
          _original = photo.original;
          _photo = photo.cropped;
          _filename = photo.name;
        });
        return;
      }
      final f = await _picker.pickImage(
        source: src,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 88,
      );
      if (f == null) return;
      final bytes = await f.readAsBytes();
      if (!mounted) return;
      final cropped = await openCropper(
        context,
        bytes,
        title: 'Crop fish photo',
      );
      if (cropped == null || !mounted) return; // closed the crop screen
      setState(() {
        _original = bytes;
        _photo = cropped;
        _filename = f.name;
      });
    } catch (e) {
      if (mounted) {
        showTopToast(
          context,
          'Could not open photo: $e',
          kind: ToastKind.error,
        );
      }
    }
  }

  Future<void> _recrop() async {
    final original = _original;
    if (original == null) return;
    final cropped = await openCropper(
      context,
      original,
      title: 'Crop fish photo',
    );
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
        appBar: AppBar(title: const Text('Sell fish')),
        body: _gate(),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Sell fish')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Form(
            key: _form,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 40),
              children: [
                _photoBox(),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (final (src, icon, label) in const [
                      (
                        ImageSource.camera,
                        Icons.photo_camera_rounded,
                        'Camera',
                      ),
                      (
                        ImageSource.gallery,
                        Icons.photo_library_rounded,
                        'Gallery',
                      ),
                    ]) ...[
                      if (src == ImageSource.gallery) const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.surfaceColor,
                            foregroundColor: context.accentColor,
                          ),
                          onPressed: _sending ? null : () => _pick(src),
                          icon: Icon(icon),
                          label: Text(label),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                SoftCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      DropdownButtonFormField<String>(
                        initialValue: _species,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Fish'),
                        items: [
                          for (final e in marketSpecies.entries)
                            DropdownMenuItem(
                              value: e.key,
                              child: Text(e.value),
                            ),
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
                                prefixText: 'Rs ',
                              ),
                              validator: (v) {
                                final n = int.tryParse((v ?? '').trim());
                                if (n == null) return 'Enter a price';
                                if (n < 50 || n > 20000) {
                                  return 'Rs 50 – 20,000';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _qty,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: const InputDecoration(
                                labelText: 'Quantity',
                                suffixText: 'kg',
                              ),
                              validator: (v) {
                                final n = double.tryParse((v ?? '').trim());
                                if (n == null) return 'Enter kg';
                                if (n < 0.5 || n > 2000) {
                                  return '0.5 – 2,000 kg';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _desc,
                        maxLines: 2,
                        maxLength: 300,
                        buildCounter: hideCounter,
                        decoration: const InputDecoration(
                          labelText: 'Notes (optional)',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _aiSwitch(),
                if (_mine!.limits.premium) ...[
                  const SizedBox(height: 10),
                  _topSwitch(_mine!.limits),
                ],
                const SizedBox(height: 14),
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
                ElevatedButton(
                  onPressed: _sending ? null : _submit,
                  child: Text(
                    _sending
                        ? (_verifyWithAi ? 'Checking your fish…' : 'Posting…')
                        : 'Post',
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
      borderRadius: BorderRadius.circular(26),
      child: Container(
        height: 240,
        color: context.surfaceColor,
        child: _photo == null
            ? PressScale(
                semanticLabel: 'Add a photo',
                onTap: _sending ? null : () => _pick(ImageSource.camera),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconTile(
                      Icons.add_a_photo_rounded,
                      context.tealTone,
                      size: 64,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Photo of the whole fish',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: context.headingColor,
                      ),
                    ),
                  ],
                ),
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
                      top: 12,
                      left: 12,
                      child: PhotoButton(
                        tooltip: 'Crop',
                        icon: Icons.crop_rounded,
                        onPressed: _recrop,
                      ),
                    ),
                ],
              ),
      ),
    );
  }

  Widget _aiSwitch() => _switchCard(
    icon: Icons.verified_rounded,
    tone: context.freshTone,
    title: 'Check with AI',
    text: 'Fresh fish gets a Fresh badge',
    value: _verifyWithAi,
    onChanged: _sending ? null : (v) => setState(() => _verifyWithAi = v),
  );

  Widget _topSwitch(SellerLimits lim) => _switchCard(
    icon: Icons.star_rounded,
    tone: context.amberTone,
    title: 'Show at the top',
    text: lim.canAddTop
        ? '${lim.top} of ${lim.maxTop} used'
        : 'Both used. Remove Top from another fish first.',
    value: _top && lim.canAddTop,
    onChanged: _sending || !lim.canAddTop
        ? null
        : (v) => setState(() => _top = v),
  );

  Widget _switchCard({
    required IconData icon,
    required Tone tone,
    required String title,
    required String text,
    required bool value,
    required ValueChanged<bool>? onChanged,
  }) => SoftCard(
    onTap: onChanged == null ? null : () => onChanged(!value),
    child: Row(
      children: [
        IconTile(icon, tone, size: 44),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: context.textColor,
                ),
              ),
              Text(
                text,
                style: TextStyle(fontSize: 13, color: context.mutedText),
              ),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged),
      ],
    ),
  );

  Widget _plan(bool premium) {
    final lim = _mine?.limits;
    return Text(
      premium
          ? 'Stays up for ${lim?.listingDays ?? 7} days.'
          : 'Stays up for ${lim?.listingDays ?? 3} days. '
                '${lim?.active ?? 0} of ${lim?.maxActive ?? 3} free listings used.',
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 13, color: context.mutedText),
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
        'Open a shop first',
        'We check every shop before it can sell.',
        FilledButton.icon(
          onPressed: openApply,
          icon: const Icon(Icons.storefront),
          label: const Text('Open a shop'),
        ),
      ),
      'pending' => (
        Icons.hourglass_top,
        'Waiting for approval',
        'We are checking ${shop!.name}. You can sell once it is approved.',
        OutlinedButton.icon(
          onPressed: _checkShop,
          icon: const Icon(Icons.refresh),
          label: const Text('Check again'),
        ),
      ),
      'rejected' => (
        Icons.cancel_outlined,
        'Not approved',
        shop!.rejectReason.isEmpty
            ? 'Update your details and apply again.'
            : 'Reason: ${shop.rejectReason}\nUpdate your details and apply again.',
        FilledButton(onPressed: openApply, child: const Text('Apply again')),
      ),
      _ => (
        Icons.pause_circle_outline,
        '${shop!.name} is suspended',
        shop.rejectReason.isEmpty
            ? 'Please contact support.'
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
