// The whole way from the photo to the report: the app finds the fish, draws
// the border and scans by itself. A pretend camera and gallery give it real
// photos; the finder runs for real, only the server is pretended.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:camera_platform_interface/camera_platform_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show DeviceOrientation;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fish_fresh_app/data/repositories/app_provider.dart';
import 'package:fish_fresh_app/ui/core/crop_photo_view.dart';
import 'package:fish_fresh_app/ui/core/fish_border.dart';
import 'package:fish_fresh_app/ui/core/fish_finder.dart';
import 'package:fish_fresh_app/ui/core/theme.dart';
import 'package:fish_fresh_app/ui/features/scan/result_view.dart';
import 'package:fish_fresh_app/ui/features/scan/scanner_view.dart';

const _fish = 'assets/species/rohu.jpg';

/// A picture without a fish: a table with a box and a cup on it.
Future<String> _noFish() async {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  void box(Rect r, int color) => c.drawRect(r, Paint()..color = Color(color));
  box(const Rect.fromLTWH(0, 0, 600, 800), 0xFFD9D4C8);
  box(const Rect.fromLTWH(0, 420, 600, 380), 0xFF8A5A35);
  box(const Rect.fromLTWH(90, 300, 190, 210), 0xFF3E6FB0);
  c.drawCircle(const Offset(430, 470), 70, Paint()..color = Colors.white);
  final image = await rec.endRecording().toImage(600, 800);
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  final folder = Directory.systemTemp.createTempSync('fish_fresh_test');
  addTearDown(() => folder.deleteSync(recursive: true));
  final f = File('${folder.path}/table.png')
    ..writeAsBytesSync(png!.buffer.asUint8List());
  return f.path;
}

class _Gallery extends ImagePickerPlatform {
  final String path;
  _Gallery(this.path);

  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) async => XFile(path);
}

/// Shows one photo as if the phone pointed at it. Like in most phones, the
/// sensor lies on its side.
class _Camera extends CameraPlatform {
  final String path;
  final CameraImageData frame;
  final Size size;
  int taken = 0;
  bool hasLight = true;
  FlashMode light = FlashMode.off;
  FlashMode? lightOnPhoto;
  final _errors = StreamController<CameraErrorEvent>.broadcast();
  _Camera._(this.path, this.frame, this.size);

  static Future<_Camera> on(String path) async {
    final photo = await decodePhoto(File(path).readAsBytesSync());
    final w = photo.width & ~1, h = photo.height & ~1;
    final px = (await photo.toByteData())!.buffer.asUint8List();
    final y = Uint8List(w * h);
    final u = Uint8List(w * h ~/ 4), v = Uint8List(w * h ~/ 4);
    int byte(double x) => x.round().clamp(0, 255);
    for (var cy = 0; cy < w; cy++) {
      for (var cx = 0; cx < h; cx++) {
        final i = (cx * photo.width + (w - 1 - cy)) * 4;
        final r = px[i], g = px[i + 1], b = px[i + 2];
        y[cy * h + cx] = byte(0.299 * r + 0.587 * g + 0.114 * b);
        if (cx.isEven && cy.isEven) {
          final k = (cy ~/ 2) * (h ~/ 2) + cx ~/ 2;
          u[k] = byte(128 - 0.168736 * r - 0.331264 * g + 0.5 * b);
          v[k] = byte(128 + 0.5 * r - 0.418688 * g - 0.081312 * b);
        }
      }
    }
    CameraImagePlane plane(Uint8List b, int row) =>
        CameraImagePlane(bytes: b, bytesPerRow: row, bytesPerPixel: 1);
    return _Camera._(
      path,
      CameraImageData(
        format: const CameraImageFormat(ImageFormatGroup.yuv420, raw: 35),
        width: h,
        height: w,
        planes: [plane(y, h), plane(u, h ~/ 2), plane(v, h ~/ 2)],
      ),
      Size(h * 1.0, w * 1.0),
    );
  }

  @override
  Future<List<CameraDescription>> availableCameras() async => const [
    CameraDescription(
      name: 'back',
      lensDirection: CameraLensDirection.back,
      sensorOrientation: 90,
    ),
  ];

  @override
  Future<int> createCameraWithSettings(
    CameraDescription cameraDescription,
    MediaSettings mediaSettings,
  ) async => 1;

  @override
  Future<void> initializeCamera(
    int cameraId, {
    ImageFormatGroup imageFormatGroup = ImageFormatGroup.unknown,
  }) async {}

  @override
  Stream<CameraInitializedEvent> onCameraInitialized(int cameraId) =>
      Stream.value(
        CameraInitializedEvent(
          cameraId,
          size.width,
          size.height,
          ExposureMode.auto,
          false,
          FocusMode.auto,
          false,
        ),
      );

  @override
  Stream<CameraErrorEvent> onCameraError(int cameraId) => _errors.stream;

  @override
  Stream<CameraClosingEvent> onCameraClosing(int cameraId) =>
      StreamController<CameraClosingEvent>().stream;

  @override
  Stream<DeviceOrientationChangedEvent> onDeviceOrientationChanged() =>
      Stream.value(
        const DeviceOrientationChangedEvent(DeviceOrientation.portraitUp),
      );

  @override
  bool supportsImageStreaming() => true;

  @override
  Stream<CameraImageData> onStreamedFrameAvailable(
    int cameraId, {
    CameraImageStreamOptions? options,
  }) => Stream.periodic(const Duration(milliseconds: 60), (_) => frame);

  @override
  Future<void> setFlashMode(int cameraId, FlashMode mode) async {
    light = mode;
    if (mode == FlashMode.torch && !hasLight) {
      _errors.add(CameraErrorEvent(cameraId, 'No flash unit')); // as Android
    }
  }

  @override
  Future<XFile> takePicture(int cameraId) async {
    taken++;
    lightOnPhoto = light;
    return XFile(path);
  }

  @override
  Widget buildPreview(int cameraId) => Image.file(File(path), fit: BoxFit.fill);

  @override
  Future<void> dispose(int cameraId) async {}
}

final _report = {
  'status': 'SUCCESS',
  'is_fish': true,
  'species_detection': {
    'predicted_species': 'rohu',
    'display_name': 'Rohu',
    'confidence_percent': 96.0,
  },
  'freshness_detection': {
    'status': 'Fresh',
    'is_fresh': true,
    'confidence_percent': 97.0,
    'freshness_probability': 0.97,
    'quality_grade': 'Optimal Fresh',
  },
};

/// Runs [steps] on the scan page. [wait] lets real time pass until something
/// is true, or for a fixed time.
Future<void> _onScanPage(
  WidgetTester t,
  Future<void> Function(
    Future<bool> Function(bool Function() done, {int ms}) wait,
    List<int> uploads,
  )
  steps,
) async {
  t.view.physicalSize = const Size(780, 1688);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  SharedPreferences.setMockInitialValues({});
  final uploads = <int>[];
  late AppStateProvider app;
  await t.runAsync(
    () => http.runWithClient(
      () async {
        app = AppStateProvider();
        await t.pumpWidget(
          ChangeNotifierProvider.value(
            value: app,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              home: const ScannerView(),
            ),
          ),
        );
        await FishFinder.load();
        await steps((done, {ms = 8000}) async {
          final end = DateTime.now().add(Duration(milliseconds: ms));
          while (!done() && DateTime.now().isBefore(end)) {
            await Future<void>.delayed(const Duration(milliseconds: 30));
            await t.pump(const Duration(milliseconds: 30));
          }
          return done();
        }, uploads);
      },
      () => MockClient((r) async {
        if (r.url.path.endsWith('/api/predict')) {
          uploads.add(r.bodyBytes.length);
          return http.Response(jsonEncode(_report), 200);
        }
        return http.Response('{}', 200);
      }),
    ),
  );
  await t.pumpWidget(const SizedBox());
  app.dispose();
}

bool _shown(Finder f) => f.evaluate().isNotEmpty;

/// The report shows the part inside the border, not the whole photo.
Future<void> _reportShowsTheBorder(WidgetTester t) async {
  final photo = File(_fish).readAsBytesSync();
  final fish = (await (await FishFinder.load())!.inPhoto(photo))!;
  final whole = await decodePhoto(photo);
  final report = t.widget<ResultView>(find.byType(ResultView));
  final shown = await decodePhoto(report.imageBytes!);
  final border = borderOf(fish);
  expect(shown.width, closeTo(border.width * whole.width, 2));
  expect(shown.height, closeTo(border.height * whole.height, 2));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('gallery: border, then the scan starts by itself', (t) async {
    ImagePickerPlatform.instance = _Gallery(_fish);
    await _onScanPage(t, (wait, uploads) async {
      await t.tap(find.text('Gallery'));
      expect(await wait(() => _shown(find.text('Fish found'))), isTrue);
      expect(find.byType(FishBorder), findsOneWidget);
      expect(find.text('Crop myself'), findsOneWidget);
      expect(uploads, isEmpty);
      // shot: gallery
      expect(await wait(() => _shown(find.byType(ResultView))), isTrue);
      expect(uploads, hasLength(1));
      await _reportShowsTheBorder(t);
    });
  });

  testWidgets('gallery: "Crop myself" stops the automatic scan', (t) async {
    ImagePickerPlatform.instance = _Gallery(_fish);
    await _onScanPage(t, (wait, uploads) async {
      await t.tap(find.text('Gallery'));
      expect(await wait(() => _shown(find.text('Crop myself'))), isTrue);
      await t.tap(find.text('Crop myself'));
      expect(await wait(() => _shown(find.byType(CropPhotoView))), isTrue);
      await wait(() => uploads.isNotEmpty, ms: 2600);
      expect(uploads, isEmpty);
      // shot: crop
    });
  });

  testWidgets('gallery: a photo of a person opens the crop screen', (t) async {
    ImagePickerPlatform.instance = _Gallery('test/not_fish/person.jpg');
    await _onScanPage(t, (wait, uploads) async {
      await t.tap(find.text('Gallery'));
      expect(await wait(() => _shown(find.byType(CropPhotoView))), isTrue);
      expect(uploads, isEmpty);
    });
  });

  testWidgets('camera: held still on a fish, it scans by itself', (t) async {
    await _onScanPage(t, (wait, uploads) async {
      final camera = await _Camera.on(_fish);
      CameraPlatform.instance = camera;
      await t.tap(find.text('Camera'));
      expect(await wait(() => _shown(find.text('Hold still'))), isTrue);
      expect(find.text('Auto'), findsOneWidget);
      expect(camera.taken, 0);
      // shot: camera
      expect(await wait(() => _shown(find.byType(ResultView))), isTrue);
      expect(camera.taken, 1);
      expect(uploads, hasLength(1));
      await _reportShowsTheBorder(t);
    });
  });

  testWidgets('camera: on "Manual" only the button takes a photo', (t) async {
    await _onScanPage(t, (wait, uploads) async {
      final camera = await _Camera.on(_fish);
      CameraPlatform.instance = camera;
      await t.tap(find.text('Camera'));
      expect(await wait(() => _shown(find.text('Auto'))), isTrue);
      await t.tap(find.text('Auto'));
      await wait(() => camera.taken > 0, ms: 2600);
      expect(find.text('Manual'), findsOneWidget);
      expect(find.byType(FishBorder), findsNothing);
      expect(camera.taken, 0);
      // shot: manual
      await t.tap(find.bySemanticsLabel('Take photo'));
      expect(await wait(() => _shown(find.byType(CropPhotoView))), isTrue);
      expect(camera.taken, 1);
      expect(uploads, isEmpty);
    });
  });

  testWidgets('camera: the flashlight', (t) async {
    await _onScanPage(t, (wait, uploads) async {
      final camera = await _Camera.on(await _noFish());
      CameraPlatform.instance = camera;
      final on = find.byTooltip('Turn the light on');
      final off = find.byTooltip('Turn the light off');
      await t.tap(find.text('Camera'));
      expect(await wait(() => _shown(on)), isTrue);
      expect(camera.light, FlashMode.off);
      // shot: dark
      await t.tap(on);
      expect(await wait(() => _shown(off)), isTrue);
      expect(camera.light, FlashMode.torch);
      // shot: light
      // It lights the photo, but does not shine while the user crops.
      await t.tap(find.bySemanticsLabel('Take photo'));
      expect(await wait(() => _shown(find.byType(CropPhotoView))), isTrue);
      expect(camera.lightOnPhoto, FlashMode.torch);
      expect(camera.light, FlashMode.off);
      // Back to take it again: the light is on again.
      await t.tap(find.byTooltip('Cancel'));
      expect(await wait(() => camera.light == FlashMode.torch), isTrue);
      await wait(() => !_shown(find.byType(CropPhotoView)));
      await t.tap(off);
      expect(await wait(() => _shown(on)), isTrue);
      expect(camera.light, FlashMode.off);
    });
  });

  testWidgets('camera without a flashlight: the button goes away', (t) async {
    await _onScanPage(t, (wait, uploads) async {
      final camera = await _Camera.on(await _noFish())
        ..hasLight = false;
      CameraPlatform.instance = camera;
      final on = find.byTooltip('Turn the light on');
      await t.tap(find.text('Camera'));
      expect(await wait(() => _shown(on)), isTrue);
      await t.tap(on);
      final message = find.text('This camera has no flashlight.');
      expect(await wait(() => _shown(message)), isTrue);
      expect(on, findsNothing);
      expect(camera.light, FlashMode.off);
      await wait(() => !_shown(message));
    });
  });

  for (final what in ['a table', 'a person']) {
    testWidgets('camera: no border and no photo of $what', (t) async {
      await _onScanPage(t, (wait, uploads) async {
        final camera = await _Camera.on(
          what == 'a table' ? await _noFish() : 'test/not_fish/person.jpg',
        );
        CameraPlatform.instance = camera;
        await t.tap(find.text('Camera'));
        expect(await wait(() => _shown(find.text('Auto'))), isTrue);
        var border = false;
        await wait(() {
          border = border || _shown(find.byType(FishBorder));
          return border || camera.taken > 0;
        }, ms: 2600);
        expect(border, isFalse);
        expect(camera.taken, 0);
      });
    });
  }
}
