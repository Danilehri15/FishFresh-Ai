import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../../../data/models/market_models.dart';
import '../../../data/repositories/app_provider.dart';
import '../../../data/services/marketplace_api_service.dart';
import '../../core/theme.dart';
import 'market_widgets.dart';
import '../../core/crop_photo_view.dart';
import '../../core/top_toast.dart';

const cityCenters = {
  'Islamabad': LatLng(33.6844, 73.0479),
  'Rawalpindi': LatLng(33.5973, 73.0479),
  'Lahore': LatLng(31.5204, 74.3587),
  'Karachi': LatLng(24.8607, 67.0011),
};

/// Apply to open a shop (or update a pending / rejected application).
class ShopApplyView extends StatefulWidget {
  final MarketShop? existing;
  const ShopApplyView({super.key, this.existing});

  @override
  State<ShopApplyView> createState() => _ShopApplyViewState();
}

class _ShopApplyViewState extends State<ShopApplyView> {
  final _form = GlobalKey<FormState>();
  final _map = MapController();
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _area = TextEditingController(text: widget.existing?.area);
  late final _address = TextEditingController(text: widget.existing?.address);
  late final _phone = TextEditingController(text: widget.existing?.phone);
  late final _desc = TextEditingController(text: widget.existing?.description);
  late String _city = widget.existing?.city ?? 'Islamabad';
  late bool _whatsapp = widget.existing?.whatsapp ?? true;
  late LatLng? _pin = widget.existing == null
      ? null
      : LatLng(widget.existing!.latitude, widget.existing!.longitude);
  Uint8List? _cnicFront;
  Uint8List? _cnicBack;
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_name, _area, _address, _phone, _desc]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _useMyLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw 'Location is turned off.';
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        throw 'Location permission was not given.';
      }
      final pos = await Geolocator.getCurrentPosition();
      final p = LatLng(pos.latitude, pos.longitude);
      setState(() => _pin = p);
      _map.move(p, 16);
    } catch (e) {
      if (mounted) {
        showTopToast(
          context,
          '$e Tap the map to place your shop instead.',
          kind: ToastKind.error,
          icon: Icons.location_off_rounded,
        );
      }
    }
  }

  /// CNIC photos: front first, then back. A first application needs both;
  /// an update keeps the CNIC already on file unless a new photo is added.
  Future<void> _pickCnic(bool front) async {
    final src = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take a photo'),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from gallery'),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (src == null) return;
    try {
      final f = await ImagePicker().pickImage(
        source: src,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 90,
      );
      if (f == null) return;
      final raw = await f.readAsBytes();
      if (!mounted) return;
      final bytes = await cropPhoto(
        context,
        raw,
        title: front ? 'Crop CNIC: front' : 'Crop CNIC: back',
        shapes: CropShape.cnic,
      );
      if (bytes == null || !mounted) return; // closed the crop screen
      setState(() {
        if (front) {
          _cnicFront = bytes;
        } else {
          _cnicBack = bytes;
        }
      });
    } catch (e) {
      if (mounted) {
        showTopToast(context, 'Could not open photo: $e', kind: ToastKind.error);
      }
    }
  }

  bool get _isFirstApplication => widget.existing == null;

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    if (_isFirstApplication && _cnicFront == null) {
      setState(() => _error = 'Please add the FRONT of your CNIC.');
      return;
    }
    if (_isFirstApplication && _cnicBack == null) {
      setState(() => _error = 'Please add the BACK of your CNIC.');
      return;
    }
    if (_pin == null) {
      setState(() => _error = 'Tap the map to mark where your shop is.');
      return;
    }
    setState(() => _sending = true);
    try {
      await MarketplaceApiService.instance.applyForShop(
        userId: context.read<AppStateProvider>().userId,
        name: _name.text.trim(),
        city: _city,
        area: _area.text.trim(),
        address: _address.text.trim(),
        latitude: _pin!.latitude,
        longitude: _pin!.longitude,
        phone: _phone.text.trim(),
        whatsapp: _whatsapp,
        description: _desc.text.trim(),
        cnicFront: _cnicFront,
        cnicBack: _cnicBack,
      );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: Icon(Icons.hourglass_top, size: 40, color: ctx.accentColor),
          title: const Text('Application sent'),
          content: const Text(
            'An admin will review your shop. Once approved it gets its own page, an "Approved shop" badge and a pin on the Heatmap.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      if (mounted) Navigator.pop(context, true);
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
    String? required(String? v) =>
        (v ?? '').trim().length < 2 ? 'Required' : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existing == null ? 'Open a Shop' : 'Shop Application',
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Form(
            key: _form,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
              children: [
                Text(
                  'Shop details',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: context.headingColor,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _name,
                  decoration: const InputDecoration(
                    labelText: 'Shop name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v ?? '').trim().length < 3 ? 'At least 3 letters' : null,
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
                        onChanged: (v) {
                          setState(() => _city = v!);
                          _map.move(cityCenters[v]!, 12);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _area,
                        decoration: const InputDecoration(
                          labelText: 'Area / market',
                          hintText: 'G-9 Markaz',
                          border: OutlineInputBorder(),
                        ),
                        validator: required,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _address,
                  decoration: const InputDecoration(
                    labelText: 'Address (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Shop phone',
                    hintText: '0300 1234567',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      RegExp(
                        r'^\+?[0-9][0-9 \-]{8,16}$',
                      ).hasMatch((v ?? '').trim())
                      ? null
                      : 'Enter a valid number',
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _whatsapp,
                  onChanged: (v) => setState(() => _whatsapp = v),
                  title: const Text('Customers can message on WhatsApp'),
                ),
                TextFormField(
                  controller: _desc,
                  maxLines: 2,
                  maxLength: 300,
                  decoration: const InputDecoration(
                    labelText: 'About your shop (optional)',
                    hintText: 'What you sell, delivery, opening hours…',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                _cnicSection(),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Shop location',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: context.headingColor,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _useMyLocation,
                      icon: const Icon(Icons.my_location, size: 18),
                      label: const Text('Use my location'),
                    ),
                  ],
                ),
                Text(
                  'Tap the map to place your shop pin.',
                  style: TextStyle(fontSize: 12, color: context.mutedText),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    height: 260,
                    child: FlutterMap(
                      mapController: _map,
                      options: MapOptions(
                        initialCenter: _pin ?? cityCenters[_city]!,
                        initialZoom: _pin == null ? 12 : 15,
                        onTap: (_, p) => setState(() => _pin = p),
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.example.fish_fresh_app',
                        ),
                        if (_pin != null)
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: _pin!,
                                width: 44,
                                height: 44,
                                alignment: Alignment.topCenter,
                                child: const Icon(
                                  Icons.location_on,
                                  size: 44,
                                  color: Color(0xFFD32F2F),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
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
                const SizedBox(height: 18),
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
                        : const Icon(Icons.send),
                    label: const Text(
                      'Send for approval',
                      style: TextStyle(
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

  Widget _cnicSection() {
    final keepOnFile = !_isFirstApplication;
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
              Icon(Icons.badge_outlined, color: context.accentColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Owner verification: CNIC',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: context.headingColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            keepOnFile
                ? 'Your CNIC is already on file. Add new photos only if you want to replace them.'
                : 'Required to open a shop. Add the front first, then the back.',
            style: TextStyle(fontSize: 12, color: context.textColor),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _cnicTile(front: true, enabled: true)),
              const SizedBox(width: 10),
              // The back unlocks once the front is added (first application).
              Expanded(
                child: _cnicTile(
                  front: false,
                  enabled: keepOnFile || _cnicFront != null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.lock_outline, size: 15, color: context.mutedText),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Stored encrypted and visible only to Fish Fresh admins, to verify shop owners. '
                  'Never shown to buyers. Deleted with your account.',
                  style: TextStyle(fontSize: 11, color: context.mutedText),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cnicTile({required bool front, required bool enabled}) {
    final bytes = front ? _cnicFront : _cnicBack;
    final label = front ? '1. Front side' : '2. Back side';
    final color = bytes != null
        ? freshColor(context)
        : (enabled ? context.accentColor : context.mutedText);
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: enabled && !_sending ? () => _pickCnic(front) : null,
        child: Container(
          height: 120,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: context.subtleFill,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color, width: bytes != null ? 2 : 1),
          ),
          child: bytes != null
              ? Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.memory(bytes, fit: BoxFit.cover),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        color: Colors.black54,
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.check_circle,
                              size: 14,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                '$label · tap to change',
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      front ? Icons.badge : Icons.flip,
                      size: 32,
                      color: color,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      label,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                    Text(
                      enabled ? 'Tap to add' : 'Add the front first',
                      style: TextStyle(fontSize: 11, color: context.mutedText),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
