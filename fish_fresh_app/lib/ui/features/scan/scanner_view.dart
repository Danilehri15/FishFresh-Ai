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
  String _selectedFileName = '';
  static const String _guide =
      'Place the whole raw fish in the photo: clear, close-up, in good light, '
      'with the entire fish inside the frame.';

  /// Lens-style: pick/capture then analyze straight away — no crop or confirm step.
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 90,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      // Lens-style crop: a draggable frame pre-placed on the fish, then it
      // analyzes automatically. Closing the crop screen cancels.
      final cropped =
          await openCropper(context, bytes, title: 'Crop fish photo', lens: true);
      if (cropped == null || !mounted) return;
      setState(() {
        _selectedImageBytes = cropped;
        _selectedFileName = file.name;
      });
      await _runScan();
    } catch (e) {
      if (!mounted) return;
      showTopToast(context, 'Could not open the photo: $e', kind: ToastKind.error);
    }
  }

  Future<void> _runScan() async {
    final bytes = _selectedImageBytes;
    if (bytes == null) return;
    final state = context.read<AppStateProvider>();

    try {
      final res = await state.scanFishImage(bytes, _selectedFileName);
      if (mounted && res != null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ResultView(result: res, imageBytes: bytes)),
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
    final hasImage = _selectedImageBytes != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Fish Scanner'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Guide hint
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

            // Viewfinder — tap to pick (empty) or re-scan (after an error).
            GestureDetector(
              onTap: state.isScanning
                  ? null
                  : (hasImage ? _runScan : () => _pickImage(ImageSource.gallery)),
              child: Container(
                height: 320,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: context.surfaceColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: AppTheme.primaryTeal.withValues(alpha: 0.3), width: 2),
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
                  child: hasImage
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            ImageFiltered(
                              imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                              child: Image.memory(_selectedImageBytes!, fit: BoxFit.cover),
                            ),
                            ColoredBox(color: Colors.black.withValues(alpha: 0.25)),
                            Image.memory(_selectedImageBytes!, fit: BoxFit.contain),
                            if (state.isScanning)
                              const FishScanOverlay()
                            else ...[
                              // Idle with an image only happens after a failed scan.
                              Positioned.fill(
                                child: Container(
                                  alignment: Alignment.center,
                                  color: Colors.black.withValues(alpha: 0.35),
                                  child: const Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.refresh, color: Colors.white, size: 40),
                                      SizedBox(height: 8),
                                      Text('Tap to scan again',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: IconButton.filled(
                                  tooltip: 'Remove photo',
                                  style: IconButton.styleFrom(
                                      backgroundColor: Colors.black54),
                                  icon: const Icon(Icons.close,
                                      color: Colors.white, size: 18),
                                  onPressed: () =>
                                      setState(() => _selectedImageBytes = null),
                                ),
                              ),
                            ],
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.center_focus_strong,
                                size: 60, color: context.mutedText),
                            const SizedBox(height: 12),
                            Text(
                              'Tap to scan a fish',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: context.mutedText),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Opens your photos — analyzed instantly',
                              style: TextStyle(fontSize: 11, color: context.mutedText),
                            ),
                          ],
                        ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Two entry points, just like Lens — each scans immediately on selection.
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryTeal,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Camera',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    onPressed: state.isScanning
                        ? null
                        : () => _pickImage(ImageSource.camera),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: context.accentColor),
                    ),
                    icon: Icon(Icons.photo_library, color: context.accentColor),
                    label: Text('Gallery',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: context.accentColor)),
                    onPressed: state.isScanning
                        ? null
                        : () => _pickImage(ImageSource.gallery),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
