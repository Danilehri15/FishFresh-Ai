import 'dart:convert';
import 'dart:ui' as ui;

import 'package:camera/camera.dart' show CameraImage;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_litert/flutter_litert.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;

import 'constants.dart';

/// Where the fish is in a photo. [box] goes from 0 to 1 over the photo.
class FoundFish {
  final double sure;
  final ui.Rect box;
  final double ratio; // width / height of the whole photo
  const FoundFish(this.sure, this.box, {this.ratio = 1});
}

/// Finds the fish in a photo or a camera picture, on the phone itself (no
/// internet). Browsers cannot run the network well, so the website asks our
/// server. It is only for the border and the crop: whether it really is a
/// fish, and which one, is still decided by the scan.
class FishFinder {
  FishFinder._(this._runner);

  static const _asset = 'assets/models/fish_finder.tflite';
  static const side = 224;

  /// Below this the live camera shows no border.
  static const sureFrom = 0.6;

  /// A single photo gets only one look, so there it may be less sure. The scan
  /// still turns away photos without a fish.
  static const photoFrom = 0.4;

  final IsolateInterpreter? _runner; // null on the website
  static Future<FishFinder?>? _shared;

  /// The finder, or null when this device cannot run it. The app then works
  /// as before, with the crop screen.
  static Future<FishFinder?> load() => _shared ??= _load();

  static Future<FishFinder?> _load() async {
    if (kIsWeb) return FishFinder._(null);
    try {
      final data = await rootBundle.load(_asset);
      final net = _open(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      );
      final runner = await IsolateInterpreter.create(address: net.address);
      return FishFinder._(runner);
    } catch (e) {
      debugPrint('Fish finder not available: $e');
      return null;
    }
  }

  /// XNNPACK makes one look about five times faster. A phone that cannot run
  /// it gets the plain, slower way.
  static Interpreter _open(Uint8List model) {
    try {
      final fast = InterpreterOptions()
        ..addDelegate(
          XNNPackDelegate(options: XNNPackDelegateOptions(numThreads: 2)),
        );
      return Interpreter.fromBuffer(model, options: fast)..allocateTensors();
    } catch (e) {
      debugPrint('Fish finder runs without XNNPACK: $e');
      return Interpreter.fromBuffer(model)..allocateTensors();
    }
  }

  /// [rgb]: a 224 x 224 picture, 0 to 255.
  Future<FoundFish?> inPixels(Float32List rgb, {double from = sureFrom}) async {
    // Handed over as one block of bytes: much faster than nested lists.
    final input = rgb.buffer.asUint8List(rgb.offsetInBytes, rgb.lengthInBytes);
    final output = [List.filled(5, 0.0)];
    await _runner!.run(input, output);
    return fishFrom(output.first, from: from);
  }

  /// Finds the fish in a photo file (JPEG, PNG, ...).
  Future<FoundFish?> inPhoto(Uint8List bytes) async {
    final photo = await decodePhoto(bytes);
    try {
      final found = _runner == null
          ? await askServer(photo)
          : await inPixels(await _square(photo), from: photoFrom);
      if (found == null) return null;
      return FoundFish(
        found.sure,
        found.box,
        ratio: photo.width / photo.height,
      );
    } finally {
      photo.dispose();
    }
  }

  /// Sends a very small copy of the photo to our server. No answer in time
  /// means no border: then the crop screen opens as usual.
  @visibleForTesting
  static Future<FoundFish?> askServer(ui.Image photo) async {
    final small = await _draw(photo, _all(photo), side, side);
    final data = await small.toByteData(format: ui.ImageByteFormat.rawRgba);
    small.dispose();
    final request =
        http.MultipartRequest(
            'POST',
            Uri.parse('${AppConstants.webApiUrl}/api/find-fish'),
          )
          ..files.add(
            http.MultipartFile.fromBytes(
              'file',
              _jpeg((data!.buffer.asUint8List(), side, side)),
              filename: 'small.jpg',
            ),
          );
    final answer = await request.send().timeout(const Duration(seconds: 8));
    if (answer.statusCode != 200) return null;
    final fish = jsonDecode(await answer.stream.bytesToString())['fish'];
    if (fish is! List || fish.length != 5) return null;
    return fishFrom([
      for (final v in fish) (v as num).toDouble(),
    ], from: photoFrom);
  }

  static ui.Rect _all(ui.Image photo) =>
      ui.Rect.fromLTWH(0, 0, photo.width * 1.0, photo.height * 1.0);

  /// Finds the fish in one live camera picture. [turn] is how many degrees
  /// clockwise the picture must be turned to stand upright.
  Future<FoundFish?> inCamera(CameraImage frame, int turn) {
    final p = frame.planes;
    if (p.length < 3) return Future.value();
    return inPixels(
      rgbFromYuv(
        width: frame.width,
        height: frame.height,
        y: p[0].bytes,
        u: p[1].bytes,
        v: p[2].bytes,
        yRow: p[0].bytesPerRow,
        uvRow: p[1].bytesPerRow,
        uvStep: p[1].bytesPerPixel ?? 1,
        turn: turn,
      ),
    );
  }

  static Future<Float32List> _square(ui.Image photo) async {
    final small = await _draw(photo, _all(photo), side, side);
    final data = await small.toByteData(format: ui.ImageByteFormat.rawRgba);
    small.dispose();
    final px = data!.buffer.asUint8List();
    final out = Float32List(side * side * 3);
    for (var i = 0, j = 0; j < out.length; i += 4) {
      out[j++] = px[i].toDouble();
      out[j++] = px[i + 1].toDouble();
      out[j++] = px[i + 2].toDouble();
    }
    return out;
  }
}

/// The network answers [sure, left, top, right, bottom].
FoundFish? fishFrom(List<double> a, {double from = FishFinder.sureFrom}) {
  final box = ui.Rect.fromLTRB(
    a[1].clamp(0.0, 1.0),
    a[2].clamp(0.0, 1.0),
    a[3].clamp(0.0, 1.0),
    a[4].clamp(0.0, 1.0),
  );
  if (a[0] < from || box.width < 0.08 || box.height < 0.04) {
    return null;
  }
  return FoundFish(a[0], box);
}

/// A camera picture (YUV 4:2:0) as the small upright RGB square the network
/// reads. Only the pixels that are needed are converted.
Float32List rgbFromYuv({
  required int width,
  required int height,
  required Uint8List y,
  required Uint8List u,
  required Uint8List v,
  required int yRow,
  required int uvRow,
  required int uvStep,
  required int turn,
  int side = FishFinder.side,
}) {
  final out = Float32List(side * side * 3);
  var k = 0;
  for (var row = 0; row < side; row++) {
    final b = (row + 0.5) / side;
    for (var col = 0; col < side; col++) {
      final a = (col + 0.5) / side;
      // (a, b) in the upright picture -> (fx, fy) in the camera's picture
      final (fx, fy) = switch (turn % 360) {
        90 => (b, 1 - a),
        180 => (1 - a, 1 - b),
        270 => (1 - b, a),
        _ => (a, b),
      };
      final px = (fx * width).floor(), py = (fy * height).floor();
      final uv = (py >> 1) * uvRow + (px >> 1) * uvStep;
      final yy = y[py * yRow + px].toDouble();
      final uu = u[uv] - 128.0, vv = v[uv] - 128.0;
      out[k++] = (yy + 1.402 * vv).clamp(0.0, 255.0);
      out[k++] = (yy - 0.344136 * uu - 0.714136 * vv).clamp(0.0, 255.0);
      out[k++] = (yy + 1.772 * uu).clamp(0.0, 255.0);
    }
  }
  return out;
}

/// The photo turned upright, as Flutter shows it.
Future<ui.Image> decodePhoto(Uint8List bytes) async {
  final codec = await ui.instantiateImageCodec(bytes);
  try {
    return (await codec.getNextFrame()).image;
  } finally {
    codec.dispose();
  }
}

Future<ui.Image> _draw(ui.Image photo, ui.Rect part, int w, int h) async {
  final rec = ui.PictureRecorder();
  ui.Canvas(rec).drawImageRect(
    photo,
    part,
    ui.Rect.fromLTWH(0, 0, w * 1.0, h * 1.0),
    ui.Paint()..filterQuality = ui.FilterQuality.medium,
  );
  final picture = rec.endRecording();
  try {
    return await picture.toImage(w, h);
  } finally {
    picture.dispose();
  }
}

/// [box] with some room around it, so fins and tail are never cut off.
ui.Rect withRoom(ui.Rect box, {double room = 0.08}) => ui.Rect.fromLTRB(
  (box.left - box.width * room).clamp(0.0, 1.0),
  (box.top - box.height * room).clamp(0.0, 1.0),
  (box.right + box.width * room).clamp(0.0, 1.0),
  (box.bottom + box.height * room).clamp(0.0, 1.0),
);

/// The border drawn on a photo, and the part the user sees from then on.
ui.Rect borderOf(FoundFish fish) => withRoom(fish.box, room: 0.03);

/// The part of the photo that is sent for the scan. Tighter cuts made the
/// server turn away or misname more real fish, and when the finder is not so
/// sure the whole photo gave the best answers.
ui.Rect scanPart(FoundFish fish) => fish.sure < FishFinder.sureFrom
    ? const ui.Rect.fromLTRB(0, 0, 1, 1)
    : roomyPart(fish);

/// The photo inside the border (to show) and the part for the scan.
Future<(Uint8List, Uint8List)> fishPhotos(
  Uint8List bytes,
  FoundFish fish,
) async =>
    (await cutOut(bytes, borderOf(fish)), await cutOut(bytes, scanPart(fish)));

/// The fish with room around it, and never a thin strip.
ui.Rect roomyPart(FoundFish fish) {
  // In units of the photo's height, so width and height can be compared.
  final r = fish.ratio;
  var w = fish.box.width * r * 1.4, h = fish.box.height * 1.4;
  final least = (w > h ? w : h) * 0.8;
  w = (w < least ? least : w).clamp(0.0, r) / r;
  h = (h < least ? least : h).clamp(0.0, 1.0);
  final left = (fish.box.center.dx - w / 2).clamp(0.0, 1.0 - w);
  final top = (fish.box.center.dy - h / 2).clamp(0.0, 1.0 - h);
  return ui.Rect.fromLTWH(left, top, w, h);
}

/// Cuts [box] (0 to 1) out of the photo, as a JPEG of at most [longest]
/// pixels, so it uploads fast.
Future<Uint8List> cutOut(
  Uint8List bytes,
  ui.Rect box, {
  int longest = 1280,
}) async {
  final photo = await decodePhoto(bytes);
  final part = ui.Rect.fromLTRB(
    box.left * photo.width,
    box.top * photo.height,
    box.right * photo.width,
    box.bottom * photo.height,
  );
  final long = part.width > part.height ? part.width : part.height;
  final scale = long > longest ? longest / long : 1.0;
  final w = (part.width * scale).round().clamp(1, longest);
  final h = (part.height * scale).round().clamp(1, longest);
  final cut = await _draw(photo, part, w, h);
  photo.dispose();
  final data = await cut.toByteData(format: ui.ImageByteFormat.rawRgba);
  cut.dispose();
  return compute(_jpeg, (data!.buffer.asUint8List(), w, h));
}

Uint8List _jpeg((Uint8List, int, int) a) => img.encodeJpg(
  img.Image.fromBytes(
    width: a.$2,
    height: a.$3,
    bytes: a.$1.buffer,
    numChannels: 4,
  ),
  quality: 90,
);

/// How much two boxes cover each other: 0 = apart, 1 = the same.
double overlap(ui.Rect a, ui.Rect b) {
  final i = a.intersect(b);
  if (i.width <= 0 || i.height <= 0) return 0;
  final both = i.width * i.height;
  return both / (a.width * a.height + b.width * b.height - both);
}
