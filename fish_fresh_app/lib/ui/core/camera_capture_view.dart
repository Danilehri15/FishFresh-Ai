import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'crop_loader.dart';

/// A photo taken with the camera and cropped.
class CapturedPhoto {
  final Uint8List original; // before cropping, so the user can crop again
  final Uint8List cropped;
  final String name;
  const CapturedPhoto(this.original, this.cropped, this.name);
}

/// Takes a photo with the app's own camera screen and goes straight to the
/// crop screen, without the phone camera's ✗ / ✓ review step. Closing the
/// crop screen goes back to the camera to take the photo again.
/// Returns null if the user closed the camera.
Future<CapturedPhoto?> takePhotoAndCrop(
  BuildContext context, {
  String title = 'Crop photo',
  bool idCard = false,
}) async {
  if (kIsWeb) {
    // In a browser the camera is opened by the browser itself.
    final f = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 90,
    );
    if (f == null) return null;
    final bytes = await f.readAsBytes();
    if (!context.mounted) return null;
    final cropped = await openCropper(context, bytes, title: title, idCard: idCard);
    return cropped == null ? null : CapturedPhoto(bytes, cropped, f.name);
  }
  return Navigator.of(context).push<CapturedPhoto>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => CameraCaptureView(title: title, idCard: idCard),
    ),
  );
}

class CameraCaptureView extends StatefulWidget {
  final String title;
  final bool idCard;
  const CameraCaptureView({super.key, required this.title, this.idCard = false});

  @override
  State<CameraCaptureView> createState() => _CameraCaptureViewState();
}

class _CameraCaptureViewState extends State<CameraCaptureView>
    with WidgetsBindingObserver {
  List<CameraDescription> _cameras = const [];
  int _index = 0;
  CameraController? _controller;
  String? _error;
  bool _busy = false;
  bool _released = false; // camera let go while the app was in the background

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  // The camera must be let go while the app is in the background.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // (The permission dialog also makes the app inactive while the camera
    // is still opening: then there is nothing to let go of yet.)
    final c = _controller;
    if (state == AppLifecycleState.inactive && c != null) {
      _controller = null;
      _released = true;
      c.dispose();
      if (mounted) setState(() {});
    } else if (state == AppLifecycleState.resumed && _released) {
      _released = false;
      _open();
    }
  }

  Future<void> _start() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        setState(() => _error = 'No camera was found on this phone.');
        return;
      }
      final back = _cameras.indexWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
      );
      _index = back < 0 ? 0 : back;
      await _open();
    } catch (e) {
      if (mounted) setState(() => _error = _message(e));
    }
  }

  Future<void> _open() async {
    final old = _controller;
    _controller = null;
    if (mounted) setState(() {});
    await old?.dispose();
    final c = CameraController(
      _cameras[_index],
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );
    try {
      await c.initialize();
      await c.setFlashMode(FlashMode.off);
    } catch (e) {
      await c.dispose();
      if (mounted) setState(() => _error = _message(e));
      return;
    }
    if (!mounted) {
      await c.dispose();
      return;
    }
    setState(() {
      _controller = c;
      _error = null;
    });
  }

  String _message(Object e) {
    if (e is CameraException &&
        (e.code.contains('Denied') || e.code.contains('denied'))) {
      return 'Camera permission is off. Allow it in the phone settings to take a photo.';
    }
    return 'Could not open the camera.';
  }

  Future<void> _capture() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized || _busy) return;
    setState(() => _busy = true);
    try {
      final file = await c.takePicture();
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      final cropped = await openCropper(
        context,
        bytes,
        title: widget.title,
        idCard: widget.idCard,
      );
      if (!mounted) return;
      if (cropped != null) {
        Navigator.of(context).pop(CapturedPhoto(bytes, cropped, file.name));
        return;
      }
      // Crop screen closed: stay here to take the photo again.
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not take the photo. Please try again.')),
        );
      }
    }
    if (mounted) setState(() => _busy = false);
  }

  void _switchCamera() {
    if (_cameras.length < 2 || _busy) return;
    _index = (_index + 1) % _cameras.length;
    _open();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
                tooltip: 'Close',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            Expanded(
              child: Center(
                child: _error != null
                    ? Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(
                          _error!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      )
                    : c == null || !c.value.isInitialized
                        ? const CircularProgressIndicator(color: Colors.white)
                        : CameraPreview(c),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 48),
                  _ShutterButton(
                    busy: _busy,
                    onTap: c == null || _error != null ? null : _capture,
                  ),
                  SizedBox(
                    width: 48,
                    child: _cameras.length > 1
                        ? IconButton(
                            icon: const Icon(Icons.flip_camera_android_rounded,
                                color: Colors.white, size: 30),
                            tooltip: 'Switch camera',
                            onPressed: _busy ? null : _switchCamera,
                          )
                        : null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShutterButton extends StatelessWidget {
  final bool busy;
  final VoidCallback? onTap;
  const _ShutterButton({required this.busy, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Take photo',
      child: GestureDetector(
        onTap: busy ? null : onTap,
        child: Container(
          width: 76,
          height: 76,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 4),
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: onTap == null ? Colors.white38 : Colors.white,
            ),
            child: busy
                ? const Padding(
                    padding: EdgeInsets.all(18),
                    child: CircularProgressIndicator(strokeWidth: 3),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
