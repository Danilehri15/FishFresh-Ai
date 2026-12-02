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

class CreateListingView extends StatefulWidget {
  const CreateListingView({super.key});

  @override
  State<CreateListingView> createState() => _CreateListingViewState();
}

class _CreateListingViewState extends State<CreateListingView> {
  final _form = GlobalKey<FormState>();
  final _price = TextEditingController();
  final _qty = TextEditingController();
  final _area = TextEditingController();
  final _phone = TextEditingController();
  final _desc = TextEditingController();
  final _picker = ImagePicker();

  Uint8List? _photo;
  String _filename = 'fish.jpg';
  String _species = 'rohu';
  String _city = 'Islamabad';
  bool _whatsapp = true;
  bool _verifyWithAi = true;
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_price, _qty, _area, _phone, _desc]) {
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
      if (mounted) {
        setState(() {
          _photo = bytes;
          _filename = f.name;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not open photo: $e')));
      }
    }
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
        city: _city,
        area: _area.text.trim(),
        phone: _phone.text.trim(),
        whatsapp: _whatsapp,
        description: _desc.text.trim(),
        verifyWithAi: _verifyWithAi,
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
    final premium =
        context.watch<AppStateProvider>().subscription?.isPremium ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Sell Fish')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Form(
            key: _form,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
              children: [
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
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _city,
                        decoration: const InputDecoration(
                          labelText: 'City',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final c in marketCities)
                            DropdownMenuItem(value: c, child: Text(c)),
                        ],
                        onChanged: _sending
                            ? null
                            : (v) => setState(() => _city = v!),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _area,
                        decoration: const InputDecoration(
                          labelText: 'Area / market',
                          hintText: 'e.g. G-9 Markaz',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone for buyers',
                    hintText: '0300 1234567',
                    prefixIcon: Icon(Icons.call),
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      RegExp(
                        r'^\+?[0-9][0-9 \-]{8,16}$',
                      ).hasMatch((v ?? '').trim())
                      ? null
                      : 'Enter a valid number, e.g. 0300 1234567',
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _whatsapp,
                  onChanged: _sending
                      ? null
                      : (v) => setState(() => _whatsapp = v),
                  title: const Text('Buyers can message me on WhatsApp'),
                ),
                TextFormField(
                  controller: _desc,
                  maxLines: 3,
                  maxLength: 300,
                  decoration: const InputDecoration(
                    labelText: 'Description (optional)',
                    hintText: 'Size, catch time, cleaning, delivery…',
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

  Widget _plan(bool premium) {
    final text = premium
        ? 'Premium seller: your listing is Featured at the top, stays up 7 days, and you can have 20 active listings.'
        : 'Free: up to 3 active listings, each live for 3 days. Premium sellers are Featured at the top, '
              'get 20 listings and 7 days.';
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
}
