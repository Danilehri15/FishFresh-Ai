// The fish finder: finds the fish in a photo and in a camera picture, on the
// device itself.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:fish_fresh_app/ui/core/fish_finder.dart';

Uint8List _file(String p) => File(p).readAsBytesSync();

/// A camera picture (YUV) of a photo, lying on its side like the sensor's.
Future<(Uint8List, Uint8List, Uint8List, int, int)> _asCamera(
  Uint8List bytes,
) async {
  final photo = await decodePhoto(bytes);
  final w = photo.width & ~1, h = photo.height & ~1;
  final px = (await photo.toByteData())!.buffer.asUint8List();
  // upright (a, b) sits at (b, h-1-a) reversed: the sensor picture is h x w
  final cw = h, ch = w;
  final y = Uint8List(cw * ch);
  final u = Uint8List((cw ~/ 2) * (ch ~/ 2));
  final v = Uint8List((cw ~/ 2) * (ch ~/ 2));
  for (var cy = 0; cy < ch; cy++) {
    for (var cx = 0; cx < cw; cx++) {
      final i = (cx * photo.width + (w - 1 - cy)) * 4;
      final r = px[i], g = px[i + 1], b = px[i + 2];
      y[cy * cw + cx] = (0.299 * r + 0.587 * g + 0.114 * b).round();
      if (cx.isEven && cy.isEven) {
        final k = (cy ~/ 2) * (cw ~/ 2) + cx ~/ 2;
        u[k] = (128 - 0.168736 * r - 0.331264 * g + 0.5 * b).round().clamp(
          0,
          255,
        );
        v[k] = (128 + 0.5 * r - 0.418688 * g - 0.081312 * b).round().clamp(
          0,
          255,
        );
      }
    }
  }
  return (y, u, v, cw, ch);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the finder and the gatekeeper must both say "fish"', () {
    bool agree(double finder, double gatekeeper) =>
        FishFinder.agree([(finder, gatekeeper)]);
    expect(agree(0.9, 0.9), isTrue);
    expect(agree(0.4, 0.99), isTrue); // the gatekeeper is very sure
    expect(agree(0.9, 0.55), isTrue); // the finder is very sure
    expect(agree(0.4, 0.6), isFalse); // both are guessing
    expect(agree(1, 0.45), isFalse); // one can never overrule the other
    expect(agree(0.05, 0.99), isFalse);
    // Fooled in one of three looks: no fish.
    expect(
      FishFinder.agree([(0.65, 0.93), (0.5, 0.01), (0.55, 0.02)]),
      isFalse,
    );
    // Not sure in one of three looks: still a fish.
    expect(FishFinder.agree([(0.9, 0.99), (0.8, 0.98), (0.4, 0.4)]), isTrue);
  });

  test('an unsure or tiny answer is no fish', () {
    expect(fishFrom([0.1, 0.1, 0.1, 0.9, 0.9]), isNull);
    expect(fishFrom([0.9, 0.5, 0.5, 0.52, 0.9]), isNull);
    expect(fishFrom([0.9, -0.1, 0.2, 1.1, 0.8])!.box.right, 1.0);
  });

  test('not so sure: only the fish is shown, the whole photo scanned', () {
    final fish = fishFrom([0.45, 0.2, 0.2, 0.8, 0.6])!;
    expect(scanPart(fish), const ui.Rect.fromLTRB(0, 0, 1, 1));
    expect(borderOf(fish).width, lessThan(0.7));
    expect(roomyPart(fish).width, inInclusiveRange(0.7, 0.99));
  });

  test('room around the fish never leaves the photo', () {
    final r = withRoom(const ui.Rect.fromLTRB(0, 0.2, 1, 0.6), room: 0.1);
    expect(r.left, 0);
    expect(r.right, 1);
    expect(r.top, closeTo(0.16, 1e-9));
  });

  test('the scanned part holds the fish and is never a thin strip', () {
    // A long thin fish at the edge of a wide photo.
    const fish = FoundFish(
      0.9,
      ui.Rect.fromLTRB(0, 0.45, 0.6, 0.55),
      ratio: 1.5,
    );
    final p = scanPart(fish);
    expect(p.left, 0);
    expect(p.right, greaterThanOrEqualTo(0.6));
    expect(p.top, lessThan(0.45));
    expect(p.bottom, inInclusiveRange(0.55, 1.0));
    expect(p.height / (p.width * 1.5), closeTo(0.8, 0.01));
    // A fish that fills the photo: the whole photo.
    final all = scanPart(
      const FoundFish(0.9, ui.Rect.fromLTRB(0, 0, 1, 1), ratio: 0.75),
    );
    expect(all, const ui.Rect.fromLTRB(0, 0, 1, 1));
  });

  test('overlap', () {
    const a = ui.Rect.fromLTRB(0, 0, 0.5, 0.5);
    expect(overlap(a, a), closeTo(1, 1e-9));
    expect(overlap(a, const ui.Rect.fromLTRB(0.6, 0.6, 1, 1)), 0);
  });

  test('a camera picture lying on its side is turned upright', () {
    // 4 x 2 sensor picture, bright only in its first column. Turned a
    // quarter clockwise, that column becomes the top row.
    final y = Uint8List.fromList([250, 0, 0, 0, 250, 0, 0, 0]);
    final uv = Uint8List.fromList([128, 128]);
    final out = rgbFromYuv(
      width: 4,
      height: 2,
      y: y,
      u: uv,
      v: uv,
      yRow: 4,
      uvRow: 2,
      uvStep: 1,
      turn: 90,
      side: 4,
    );
    double at(int row, int col) => out[(row * 4 + col) * 3];
    expect(at(0, 0), 250);
    expect(at(0, 3), 250);
    expect(at(1, 0), 0);
    expect(at(3, 3), 0);
  });

  testWidgets('finds and cuts out the fish in photos of our fish', (t) async {
    await t.runAsync(() async {
      final finder = await FishFinder.load();
      expect(finder, isNotNull, reason: 'the finder must load');
      var found = 0;
      final photos = Directory(
        'assets/species',
      ).listSync().whereType<File>().toList();
      for (final f in photos) {
        final fish = await finder!.inPhoto(f.readAsBytesSync());
        if (fish != null) found++;
      }
      expect(found, greaterThanOrEqualTo(photos.length - 1));

      final bytes = photos.first.readAsBytesSync();
      final fish = (await finder!.inPhoto(bytes))!;
      final cut = await decodePhoto(await cutOut(bytes, scanPart(fish)));
      final whole = await decodePhoto(bytes);
      expect(cut.width, lessThanOrEqualTo(whole.width));
      expect(cut.width, greaterThan(whole.width * 0.2));
    });
  });

  testWidgets('sees the same fish through the camera', (t) async {
    await t.runAsync(() async {
      final finder = (await FishFinder.load())!;
      final f = Directory('assets/species').listSync().whereType<File>().first;
      final bytes = _file(f.path);
      final photo = (await finder.inPhoto(bytes))!;
      final (y, u, v, w, h) = await _asCamera(bytes);
      final live = await finder.inPixels([
        rgbFromYuv(
          width: w,
          height: h,
          y: y,
          u: u,
          v: v,
          yRow: w,
          uvRow: w ~/ 2,
          uvStep: 1,
          turn: 90,
        ),
      ]);
      expect(live, isNotNull);
      expect(overlap(live!.box, photo.box), greaterThan(0.7));
    });
  });

  testWidgets('the website asks the server where the fish is', (t) async {
    await t.runAsync(() async {
      final photo = await decodePhoto(_file('assets/species/rohu.jpg'));
      Future<FoundFish?> ask(int status, Object? fish) => http.runWithClient(
        () => FishFinder.askServer(photo),
        () => MockClient((r) async {
          expect(r.url.path, '/api/find-fish');
          expect(r.bodyBytes.length, lessThan(60000));
          return http.Response(jsonEncode({'fish': fish}), status);
        }),
      );
      final found = await ask(200, [0.9, 0.1, 0.2, 0.8, 1]);
      expect(found!.box, const ui.Rect.fromLTRB(0.1, 0.2, 0.8, 1));
      expect(await ask(200, [0.39, 0.1, 0.2, 0.8, 1]), isNull);
      expect(await ask(200, [0.0, 0.1, 0.2, 0.8, 1]), isNull); // a person
      expect(await ask(200, null), isNull);
      expect(await ask(404, null), isNull);
    });
  });

  // NASA's portrait of Eileen Collins, a cup of coffee and a cat: free test
  // pictures from scikit-image. They are turned and cut in many ways, as a
  // camera would see them.
  testWidgets('no border on people, things and animals', (t) async {
    await t.runAsync(() async {
      final finder = (await FishFinder.load())!;
      for (final name in ['person', 'cup', 'cat']) {
        final photo = File('test/not_fish/$name.jpg').readAsBytesSync();
        for (final part in const [
          ui.Rect.fromLTRB(0, 0, 1, 1),
          ui.Rect.fromLTRB(0, 0, 0.7, 0.7),
          ui.Rect.fromLTRB(0.3, 0, 1, 0.7),
          ui.Rect.fromLTRB(0, 0.3, 0.7, 1),
          ui.Rect.fromLTRB(0.3, 0.3, 1, 1),
          ui.Rect.fromLTRB(0.2, 0.3, 0.9, 0.7),
        ]) {
          final fish = await finder.inPhoto(await cutOut(photo, part));
          expect(fish, isNull, reason: '$name, $part');
        }
      }
    });
  });

  testWidgets('no border on an empty picture', (t) async {
    await t.runAsync(() async {
      final finder = (await FishFinder.load())!;
      final grey = Float32List(FishFinder.side * FishFinder.side * 3)
        ..fillRange(0, FishFinder.side * FishFinder.side * 3, 120);
      expect(await finder.inPixels([grey]), isNull);
    });
  });
}
