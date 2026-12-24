import 'dart:typed_data';
import 'dart:ui' show ImageFilter;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/app_provider.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import 'fish_scan_overlay.dart';
import 'result_view.dart';
import '../../core/camera_capture_view.dart';
import '../../core/crop_loader.dart';
import '../../core/fish_border.dart';
import '../../core/fish_finder.dart';
import '../../core/top_toast.dart';

class ScannerView extends StatefulWidget {
  final int initialTab;
  const ScannerView({super.key, this.initialTab = 0});

  @override
  State<ScannerView> createState() => _ScannerViewState();
}

class _ScannerViewState extends State<ScannerView>
    with SingleTickerProviderStateMixin {
  final ImagePicker _picker = ImagePicker();
  Uint8List? _selectedImageBytes; // what the user sees
  Uint8List? _scanBytes; // the same fish with more room; null = the same photo
  Uint8List? _originalBytes; // before cropping, so the user can crop again
  String _selectedFileName = '';

  /// The fish the app found in a picked photo: its border is shown for a
  /// moment, then the scan starts by itself.
  FoundFish? _found;
  bool _finding = false;
  late final AnimationController _wait =
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1900),
      )..addStatusListener((s) {
        if (s == AnimationStatus.completed) _scanFound();
      });

  @override
  void initState() {
    super.initState();
    FishFinder.load(); // ready by the time a photo is picked
  }

  @override
  void dispose() {
    _wait.dispose();
    super.dispose();
  }

  void _forgetFound() {
    _wait.reset();
    _found = null;
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      setState(_forgetFound);
      if (source == ImageSource.camera && !kIsWeb) {
        // Our own camera: finds the fish by itself, or opens the crop screen.
        final photo = await takePhotoAndCrop(
          context,
          title: 'Crop fish photo',
          findFish: true,
        );
        if (photo == null || !mounted) return;
        setState(() {
          _originalBytes = photo.original;
          _selectedImageBytes = photo.cropped;
          _scanBytes = photo.forScan;
          _selectedFileName = photo.name;
        });
        if (photo.auto) await _runScan();
        return;
      }
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 90,
      );
      if (file != null) {
        final bytes = await file.readAsBytes();
        if (!mounted) return;
        setState(() {
          _finding = true;
          _originalBytes = bytes;
          _selectedImageBytes = bytes;
          _scanBytes = null;
          _selectedFileName = file.name;
        });
        FoundFish? found;
        try {
          found = await (await FishFinder.load())?.inPhoto(bytes);
        } catch (_) {}
        if (!mounted || _originalBytes != bytes) return;
        setState(() {
          _finding = false;
          _found = found;
        });
        if (found != null) {
          _wait.forward(from: 0);
          return;
        }
        // No fish found by itself: the user shows where it is.
        final cropped = await openCropper(context, bytes, title: 'Crop fish photo');
        if (cropped == null || !mounted) return; // closed the crop screen
        setState(() {
          _originalBytes = bytes;
          _selectedImageBytes = cropped;
          _selectedFileName = file.name;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _finding = false);
      showTopToast(context, 'Could not open the photo: $e', kind: ToastKind.error);
    }
  }

  Future<void> _recrop() async {
    final original = _originalBytes;
    if (original == null) return;
    _wait.stop(); // the user takes over
    final found = _found;
    final cropped = await openCropper(
      context,
      original,
      title: 'Crop fish photo',
      start: found == null ? null : roomyPart(found),
    );
    if (cropped != null && mounted) {
      setState(() {
        _selectedImageBytes = cropped;
        _scanBytes = null;
        _forgetFound();
      });
    }
  }

  /// Cuts the photo at the border, shows that part and scans it.
  Future<void> _scanFound() async {
    final found = _found, original = _originalBytes;
    if (found == null || original == null) return;
    var shown = original;
    Uint8List? forScan;
    try {
      (shown, forScan) = await fishPhotos(original, found);
    } catch (_) {} // then the whole photo is scanned
    if (!mounted || _originalBytes != original) return;
    setState(() {
      _selectedImageBytes = shown;
      _scanBytes = forScan;
      _forgetFound();
    });
    await _runScan();
  }

  Future<void> _runScan() async {
    if (_selectedImageBytes == null) return;
    final state = context.read<AppStateProvider>();

    try {
      final res = await state.scanFishImage(
        _scanBytes ?? _selectedImageBytes!,
        _selectedFileName,
      );
      if (mounted && res != null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ResultView(result: res, imageBytes: _selectedImageBytes)),
        );
      }
    } catch (e) {
      if (mounted) {
        showErrorToast(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scanning = context.watch<AppStateProvider>().isScanning;
    final hasPhoto = _selectedImageBytes != null;
    final frame = (MediaQuery.of(context).size.height * 0.46).clamp(
      280.0,
      460.0,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Scan a fish')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
        child: SafeArea(
          top: false,
          child: MaxWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Rise(
                  child: Container(
                    height: frame,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: context.surfaceColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: AnimatedSwitcher(
                      duration: MediaQuery.of(context).disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 350),
                      layoutBuilder: (current, previous) => Stack(
                        fit: StackFit.expand,
                        children: [...previous, ?current],
                      ),
                      child: _found != null
                          ? _foundPreview(_found!)
                          : hasPhoto
                          ? _preview(scanning)
                          : _emptyFrame(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (_found != null) ...[
                  ElevatedButton.icon(
                    style: _tall,
                    onPressed: () {
                      _wait.stop();
                      _scanFound();
                    },
                    icon: const Icon(Icons.auto_awesome_rounded),
                    label: const Text('Scan now'),
                  ),
                  const SizedBox(height: 12),
                  _ColorButton(
                    icon: Icons.crop_rounded,
                    label: 'Crop myself',
                    tone: context.blueTone,
                    onPressed: _recrop,
                  ),
                ] else if (_finding) ...[
                  ElevatedButton.icon(
                    style: _tall,
                    onPressed: null,
                    icon: const Icon(Icons.center_focus_strong_rounded),
                    label: const Text('Looking for the fish…'),
                  ),
                ] else if (hasPhoto) ...[
                  ElevatedButton.icon(
                    style: _tall,
                    onPressed: scanning ? null : _runScan,
                    icon: const Icon(Icons.auto_awesome_rounded),
                    label: Text(scanning ? 'Scanning your fish…' : 'Scan fish'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _ColorButton(
                          icon: Icons.photo_camera_rounded,
                          label: 'Retake',
                          tone: context.blueTone,
                          onPressed: scanning
                              ? null
                              : () => _pickImage(ImageSource.camera),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ColorButton(
                          icon: Icons.photo_library_rounded,
                          label: 'Gallery',
                          tone: context.amberTone,
                          onPressed: scanning
                              ? null
                              : () => _pickImage(ImageSource.gallery),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  Rise(
                    index: 1,
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: _tall,
                            onPressed: () => _pickImage(ImageSource.camera),
                            icon: const Icon(Icons.photo_camera_rounded),
                            label: const Text('Camera'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ColorButton(
                            icon: Icons.photo_library_rounded,
                            label: 'Gallery',
                            tone: context.amberTone,
                            onPressed: () => _pickImage(ImageSource.gallery),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Rise(
                    index: 2,
                    child: Row(
                      children: [
                        _Tip(Icons.set_meal_rounded, 'Whole fish'),
                        _Tip(Icons.zoom_in_rounded, 'Close up'),
                        _Tip(Icons.wb_sunny_rounded, 'Good light'),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _emptyFrame() => PressScale(
    key: const ValueKey('empty'),
    semanticLabel: 'Take a photo of your fish',
    onTap: () => _pickImage(ImageSource.camera),
    child: Stack(
      fit: StackFit.expand,
      children: [
        Padding(
          padding: const EdgeInsets.all(26),
          child: CustomPaint(painter: _CornerPainter(context.accentColor)),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/branding/hero_fish.png',
              width: 170,
              excludeFromSemantics: true,
            ),
            const SizedBox(height: 18),
            Text(
              'Add a photo of your fish',
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
                color: context.headingColor,
              ),
            ),
          ],
        ),
      ],
    ),
  );

  /// The whole photo with the border around the fish.
  Widget _foundPreview(FoundFish found) {
    final bytes = _originalBytes!;
    return Stack(
      key: ObjectKey(found),
      fit: StackFit.expand,
      children: [
        ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Image.memory(bytes, fit: BoxFit.cover),
        ),
        ColoredBox(color: Colors.black.withValues(alpha: 0.25)),
        Center(
          child: AspectRatio(
            aspectRatio: found.ratio,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.memory(bytes, fit: BoxFit.fill),
                AnimatedBuilder(
                  animation: _wait,
                  builder: (_, _) => FishBorder(
                    box: borderOf(found),
                    progress: _wait.value,
                    label: 'Fish found',
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _preview(bool scanning) {
    final bytes = _selectedImageBytes!;
    return Stack(
      key: ObjectKey(bytes),
      fit: StackFit.expand,
      children: [
        // A blurred copy fills the frame behind the photo...
        ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Image.memory(bytes, fit: BoxFit.cover),
        ),
        ColoredBox(color: Colors.black.withValues(alpha: 0.25)),
        // ...and the whole photo is shown, never cropped.
        Image.memory(bytes, fit: BoxFit.contain),
        if (scanning)
          const FishScanOverlay()
        else if (!_finding) ...[
          Positioned(
            top: 12,
            left: 12,
            child: PhotoButton(
              tooltip: 'Crop',
              icon: Icons.crop_rounded,
              onPressed: _recrop,
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: PhotoButton(
              tooltip: 'Remove photo',
              icon: Icons.close_rounded,
              onPressed: () => setState(() {
                _selectedImageBytes = null;
                _originalBytes = null;
              }),
            ),
          ),
        ],
      ],
    );
  }
}

final _tall = ElevatedButton.styleFrom(
  minimumSize: const Size(64, _ColorButton.height),
);

/// A big button in a soft colour with a thin border, easy to see next to the
/// green main button.
class _ColorButton extends StatelessWidget {
  static const height = 58.0;
  final IconData icon;
  final String label;
  final Tone tone;
  final VoidCallback? onPressed;
  const _ColorButton({
    required this.icon,
    required this.label,
    required this.tone,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      minimumSize: const Size(64, height),
      backgroundColor: tone.bg,
      foregroundColor: tone.fg,
      side: onPressed == null
          ? null
          : BorderSide(color: tone.fg.withValues(alpha: 0.45), width: 1.5),
    ),
    onPressed: onPressed,
    icon: Icon(icon, size: 24),
    label: Text(label),
  );
}

class _Tip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Tip(this.icon, this.text);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        IconTile(icon, context.freshTone, size: 46),
        const SizedBox(height: 8),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: context.mutedText,
          ),
        ),
      ],
    ),
  );
}

/// Rounded viewfinder corners.
class _CornerPainter extends CustomPainter {
  final Color color;
  _CornerPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const r = 22.0, l = 20.0;
    for (final (x, y, dx, dy) in [
      (0.0, 0.0, 1.0, 1.0),
      (size.width, 0.0, -1.0, 1.0),
      (0.0, size.height, 1.0, -1.0),
      (size.width, size.height, -1.0, -1.0),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(x, y + dy * (r + l))
          ..lineTo(x, y + dy * r)
          ..quadraticBezierTo(x, y, x + dx * r, y)
          ..lineTo(x + dx * (r + l), y),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_CornerPainter old) => old.color != color;
}
