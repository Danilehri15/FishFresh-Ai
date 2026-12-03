import 'dart:typed_data';
import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/app_provider.dart';
import '../../core/theme.dart';
import 'fish_scan_overlay.dart';
import 'result_view.dart';
import '../../core/crop_loader.dart';
import '../../core/top_toast.dart';

class ScannerView extends StatefulWidget {
  final int initialTab;
  const ScannerView({super.key, this.initialTab = 0});

  @override
  State<ScannerView> createState() => _ScannerViewState();
}

class _ScannerViewState extends State<ScannerView> {
  final ImagePicker _picker = ImagePicker();
  Uint8List? _selectedImageBytes;
  Uint8List? _originalBytes; // before cropping, so the user can crop again
  String _selectedFileName = '';
  static const String _guide =
      'Place the whole raw fish in the photo: clear, close-up, in good light, '
      'with the entire fish inside the frame.';

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 90,
      );
      if (file != null) {
        final bytes = await file.readAsBytes();
        if (!mounted) return;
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
      showTopToast(context, 'Could not open the photo: $e', kind: ToastKind.error);
    }
  }

  Future<void> _recrop() async {
    final original = _originalBytes;
    if (original == null) return;
    final cropped = await openCropper(context, original, title: 'Crop fish photo');
    if (cropped != null && mounted) setState(() => _selectedImageBytes = cropped);
  }

  Future<void> _runScan() async {
    if (_selectedImageBytes == null) return;
    final state = context.read<AppStateProvider>();

    try {
      final res = await state.scanFishImage(_selectedImageBytes!, _selectedFileName);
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
    final state = context.watch<AppStateProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Fish Scanner'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 1. Organ Segmented Switcher removed as requested

            const SizedBox(height: 12),

            // 2. Guide Text
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.blue, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _guide,
                      style: TextStyle(fontSize: 12, color: context.textColor),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 3. Viewfinder / Image Preview Box
            Container(
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                color: context.surfaceColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.primaryTeal.withValues(alpha: 0.3), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: _selectedImageBytes != null
                    ? Stack(
                        fit: StackFit.expand,
                        children: [
                          // Blurred copy fills the frame behind the photo...
                          ImageFiltered(
                            imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                            child: Image.memory(_selectedImageBytes!, fit: BoxFit.cover),
                          ),
                          ColoredBox(color: Colors.black.withValues(alpha: 0.25)),
                          // ...and the whole photo is shown, never cropped.
                          Image.memory(_selectedImageBytes!, fit: BoxFit.contain),
                          if (state.isScanning)
                            const FishScanOverlay()
                          else ...[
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
                            Positioned(
                              top: 8,
                              right: 8,
                              child: IconButton.filled(
                                tooltip: 'Remove photo',
                                style: IconButton.styleFrom(backgroundColor: Colors.black54),
                                icon: const Icon(Icons.close, color: Colors.white, size: 18),
                                onPressed: () => setState(() {
                                  _selectedImageBytes = null;
                                  _originalBytes = null;
                                }),
                              ),
                            ),
                          ],
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_a_photo_outlined, size: 54, color: context.mutedText),
                          const SizedBox(height: 12),
                          Text(
                            'Take or upload a photo of a whole raw fish',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.bold, color: context.mutedText),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Supports JPG, PNG, WEBP',
                            style: TextStyle(fontSize: 11, color: context.mutedText),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 20),

            // 4. Capture Controls
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: context.accentColor),
                    ),
                    icon: Icon(Icons.camera_alt, color: context.accentColor),
                    label: Text('Camera', style: TextStyle(color: context.accentColor)),
                    onPressed: () => _pickImage(ImageSource.camera),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: AppTheme.accentCyan),
                    ),
                    icon: const Icon(Icons.photo_library, color: AppTheme.accentCyan),
                    label: const Text('Gallery', style: TextStyle(color: AppTheme.accentCyan)),
                    onPressed: () => _pickImage(ImageSource.gallery),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 5. Submit Scan Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryTeal,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: Icon(state.isScanning ? Icons.set_meal : Icons.auto_awesome),
                label: Text(
                  state.isScanning ? 'Scanning fish…' : 'Run Quality Scan',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: (_selectedImageBytes != null && !state.isScanning) ? _runScan : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
