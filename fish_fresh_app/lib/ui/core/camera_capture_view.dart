import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show DeviceOrientation;
import 'package:image_picker/image_picker.dart';

import 'crop_loader.dart';
import 'fish_border.dart';
import 'fish_finder.dart';
import 'top_toast.dart';

/// A photo taken with the camera and cropped.
class CapturedPhoto {
  final Uint8List original; // before cropping, so the user can crop again
  final Uint8List cropped; // what the user sees
  final Uint8List? forScan; // the same fish with more room, for the scan
  final String name;
  final bool auto; // the app found the fish and took the photo by itself
  const CapturedPhoto(
    this.original,
    this.cropped,
    this.name, {
    this.auto = false,
    this.forScan,
  });
}

/// Takes a photo with the app's own camera screen and goes straight to the
/// crop screen, without the phone camera's ✗ / ✓ review step. Closing the
/// crop screen goes back to the camera to take the photo again.
/// Returns null if the user closed the camera.
/// With [findFish] a border is drawn around the fish, and the photo is taken
/// and cropped by itself once the camera is held still on it.
Future<CapturedPhoto?> takePhotoAndCrop(
  BuildContext context, {
  String title = 'Crop photo',
  bool idCard = false,
  bool findFish = false,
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
      builder: (_) => CameraCaptureView(
        title: title,
        idCard: idCard,
        findFish: findFish,
      ),
    ),
  );
}

class CameraCaptureView extends StatefulWidget {
  final String title;
  final bool idCard;
  final bool findFish;
  const CameraCaptureView({
    super.key,
    required this.title,
    this.idCard = false,
    this.findFish = false,
  });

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
  bool _hasLight = false; // whether to show the flashlight button

  // Finding the fish by itself.
  static const _holdFor = Duration(milliseconds: 1100);
  static const _sureAfter = 2; // looks in a row before the border appears
  FishFinder? _finder;
  bool _auto = true;
  bool _looking = false; // one camera picture is being looked at
  DateTime _lastLook = DateTime(0);
  DateTime? _stillSince; // the fish has been in the same place since
  Rect? _fish;
  int _seen = 0; // looks that found it in the same place, one after another
  int _missed = 0;
  double _held = 0; // 0 to 1: how long the camera was held still

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
    if (widget.findFish) {
      FishFinder.load().then((f) {
        if (!mounted || f == null) return;
        setState(() => _finder = f);
        _look();
      });
    }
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
      _forget();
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
    _forget();
    if (mounted) setState(() {});
    await old?.dispose();
    final c = CameraController(
      _cameras[_index],
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: widget.findFish
          ? ImageFormatGroup.yuv420
          : ImageFormatGroup.jpeg,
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
      _hasLight = c.description.lensDirection == CameraLensDirection.back;
    });
    _look();
  }

  void _forget() {
    _fish = null;
    _seen = 0;
    _stillSince = null;
    _held = 0;
    _missed = 0;
  }

  /// Starts looking for the fish in the live camera pictures.
  Future<void> _look() async {
    final c = _controller;
    if (!_auto ||
        _finder == null ||
        _busy ||
        c == null ||
        !c.value.isInitialized ||
        c.value.isStreamingImages) {
      return;
    }
    try {
      await c.startImageStream(_onFrame);
    } catch (e) {
      // This phone cannot do it: the photo button still works.
      debugPrint('No live pictures: $e');
      if (mounted) setState(() => _finder = null);
    }
  }

  Future<void> _stopLooking() async {
    final c = _controller;
    if (c == null || !c.value.isStreamingImages) return;
    try {
      await c.stopImageStream();
    } catch (_) {}
  }

  /// How far the camera's picture must be turned to stand upright.
  int _turn(CameraController c) {
    final phone = switch (c.value.deviceOrientation) {
      DeviceOrientation.portraitUp => 0,
      DeviceOrientation.landscapeLeft => 90,
      DeviceOrientation.portraitDown => 180,
      DeviceOrientation.landscapeRight => 270,
    };
    final sensor = c.description.sensorOrientation;
    return c.description.lensDirection == CameraLensDirection.front
        ? (sensor + phone) % 360
        : (sensor - phone + 360) % 360;
  }

  Future<void> _onFrame(CameraImage frame) async {
    final c = _controller, finder = _finder;
    final now = DateTime.now();
    if (_looking ||
        _busy ||
        !_auto ||
        c == null ||
        finder == null ||
        now.difference(_lastLook).inMilliseconds < 130) {
      return;
    }
    _looking = true;
    _lastLook = now;
    try {
      final found = await finder.inCamera(frame, _turn(c));
      if (!mounted || _busy || !_auto || c != _controller) return;
      var box = found?.box;
      if (box != null &&
          c.description.lensDirection == CameraLensDirection.front) {
        // The selfie preview is shown as in a mirror.
        box = Rect.fromLTRB(1 - box.right, box.top, 1 - box.left, box.bottom);
      }
      _track(box);
    } catch (e) {
      debugPrint('Could not look for the fish: $e');
    } finally {
      _looking = false;
    }
  }

  void _track(Rect? box) {
    if (box == null) {
      // One missed picture is no reason to let the border jump away. But a
      // fish that was seen only once was none.
      if (_fish != null && (++_missed >= 3 || _seen < _sureAfter)) {
        setState(_forget);
      }
      return;
    }
    _missed = 0;
    final now = DateTime.now();
    final last = _fish;
    final same = last != null && overlap(last, box) >= 0.6;
    if (!same) _stillSince = now;
    setState(() {
      _seen = same || _seen >= _sureAfter ? _seen + 1 : 1;
      _fish = same ? Rect.lerp(last, box, 0.6) : box;
      _held =
          (now.difference(_stillSince!).inMilliseconds /
                  _holdFor.inMilliseconds)
              .clamp(0.0, 1.0);
    });
    if (_held >= 1 && _seen >= _sureAfter) _captureFish();
  }

  /// Takes the photo by itself and cuts the fish out of it.
  Future<void> _captureFish() async {
    final c = _controller, finder = _finder;
    if (c == null || finder == null || _busy) return;
    setState(() => _busy = true);
    try {
      await _stopLooking();
      final file = await c.takePicture();
      final bytes = await file.readAsBytes();
      final found = await finder.inPhoto(bytes);
      if (!mounted) return;
      if (found != null) {
        final (shown, forScan) = await fishPhotos(bytes, found);
        if (!mounted) return;
        Navigator.of(context).pop(
          CapturedPhoto(bytes, shown, file.name, auto: true, forScan: forScan),
        );
        return;
      }
      // The camera moved away just then: keep looking.
    } catch (e) {
      debugPrint('Could not take the photo by itself: $e');
      _auto = false;
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _forget();
    });
    _look();
  }

  void _toggleAuto() {
    setState(() {
      _auto = !_auto;
      _forget();
    });
    _auto ? _look() : _stopLooking();
  }

  /// Switches the flashlight on or off. It stays on for the photo too.
  Future<void> _setLight(bool on) async {
    final c = _controller;
    if (c == null) return;
    var works = true;
    try {
      final before = c.value.errorDescription;
      await c.setFlashMode(on ? FlashMode.torch : FlashMode.off);
      if (on) {
        // Android says a moment later that a camera has no light.
        await Future<void>.delayed(const Duration(milliseconds: 200));
        works = c.value.errorDescription == before;
        if (!works && c == _controller) await c.setFlashMode(FlashMode.off);
      }
    } catch (_) {
      works = !on;
    }
    if (works || !mounted || c != _controller) return;
    setState(() => _hasLight = false);
    showTopToast(
      context,
      'This camera has no flashlight.',
      kind: ToastKind.error,
    );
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
    final lit = c.value.flashMode == FlashMode.torch;
    setState(() => _busy = true);
    try {
      await _stopLooking();
      final file = await c.takePicture();
      if (lit) await _setLight(false); // not needed while cropping
      final bytes = await file.readAsBytes();
      Rect? start; // the crop screen starts with the fish selected
      try {
        final found = await _finder?.inPhoto(bytes);
        if (found != null) start = roomyPart(found);
      } catch (_) {}
      if (!mounted) return;
      final cropped = await openCropper(
        context,
        bytes,
        title: widget.title,
        idCard: widget.idCard,
        start: start,
      );
      if (!mounted) return;
      if (cropped != null) {
        Navigator.of(context).pop(CapturedPhoto(bytes, cropped, file.name));
        return;
      }
      // Crop screen closed: stay here to take the photo again.
    } catch (_) {
      if (mounted) {
        showTopToast(
          context,
          'Could not take the photo. Please try again.',
          kind: ToastKind.error,
        );
      }
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _forget();
    });
    await _look();
    if (lit) await _setLight(true);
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
            Row(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                  tooltip: 'Close',
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Spacer(),
                if (_finder != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: _AutoSwitch(
                      on: _auto,
                      onTap: _busy ? null : _toggleAuto,
                    ),
                  ),
              ],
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
                        : CameraPreview(
                            c,
                            child: _fish == null || _seen < _sureAfter
                                ? null
                                : FishBorder(
                                    box: _fish!,
                                    progress: _busy ? 1 : _held,
                                    label: _busy ? 'Got it!' : 'Hold still',
                                  ),
                          ),
              ),
            ),
            if (_finder != null && _error == null)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(
                  _auto
                      ? 'Point at one fish. It scans by itself.'
                      : 'Take a photo, then crop it yourself.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (c != null && _hasLight)
                    ValueListenableBuilder(
                      valueListenable: c,
                      builder: (_, value, _) {
                        final on = value.flashMode == FlashMode.torch;
                        return _RoundButton(
                          on
                              ? Icons.flashlight_on_rounded
                              : Icons.flashlight_off_rounded,
                          on ? 'Turn the light off' : 'Turn the light on',
                          on: on,
                          onTap: _busy ? null : () => _setLight(!on),
                        );
                      },
                    )
                  else
                    const SizedBox(width: _RoundButton.size),
                  _ShutterButton(
                    busy: _busy,
                    onTap: c == null || _error != null ? null : _capture,
                  ),
                  if (_cameras.length > 1)
                    _RoundButton(
                      Icons.flip_camera_android_rounded,
                      'Switch camera',
                      onTap: _busy ? null : _switchCamera,
                    )
                  else
                    const SizedBox(width: _RoundButton.size),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Auto" on: the app takes the photo by itself. Off: only the button does.
class _AutoSwitch extends StatelessWidget {
  final bool on;
  final VoidCallback? onTap;
  const _AutoSwitch({required this.on, this.onTap});

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    toggled: on,
    label: 'Scan by itself',
    excludeSemantics: true,
    child: GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: on ? const Color(0xFF2EE6B8) : Colors.white24,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              on ? Icons.center_focus_strong_rounded : Icons.crop_rounded,
              size: 18,
              color: on ? const Color(0xFF04231C) : Colors.white,
            ),
            const SizedBox(width: 6),
            Text(
              on ? 'Auto' : 'Manual',
              style: TextStyle(
                color: on ? const Color(0xFF04231C) : Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// A button beside the photo button. Yellow while it is [on].
class _RoundButton extends StatelessWidget {
  static const size = 54.0;
  final IconData icon;
  final String label;
  final bool on;
  final VoidCallback? onTap;
  const _RoundButton(this.icon, this.label, {this.on = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final front = on ? const Color(0xFF3A2A00) : Colors.white;
    final back = on ? const Color(0xFFFFD54A) : Colors.white24;
    return IconButton(
      icon: Icon(icon, size: 28),
      tooltip: label,
      onPressed: onTap,
      style: IconButton.styleFrom(
        fixedSize: const Size.square(size),
        foregroundColor: front,
        backgroundColor: back,
        disabledForegroundColor: front,
        disabledBackgroundColor: back,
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
