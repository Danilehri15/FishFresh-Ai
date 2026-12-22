import 'dart:convert';
import 'package:fish_fresh_app/ui/core/floating_nav_bar.dart';
import 'package:fish_fresh_app/ui/features/heatmap/heatmap_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// A phone in Islamabad whose owner answers the location question.
class _Phone extends GeolocatorPlatform {
  final LocationPermission answer;
  int asked = 0;
  _Phone(this.answer);

  @override
  Future<LocationPermission> checkPermission() async =>
      asked == 0 ? LocationPermission.denied : answer;

  @override
  Future<LocationPermission> requestPermission() async {
    asked++;
    return answer;
  }

  @override
  Future<Position> getCurrentPosition({
    LocationSettings? locationSettings,
  }) async => Position(
    latitude: 33.66,
    longitude: 73.02,
    timestamp: DateTime(2026),
    accuracy: 10,
    altitude: 0,
    altitudeAccuracy: 0,
    heading: 0,
    headingAccuracy: 0,
    speed: 0,
    speedAccuracy: 0,
  );
}

Map<String, dynamic> _market(String name, double lat, double lng) => {
  'market_name': name,
  'city': 'x',
  'latitude': lat,
  'longitude': lng,
  'avg_freshness_score': 0.8,
  'total_scans': 5,
  'fresh_count': 4,
  'spoiled_count': 1,
};

/// What the server answers.
List<Map<String, dynamic>> markets = [];

void main() {
  setUp(
    () => markets = [
      _market('Near', 33.70, 73.05),
      _market('Karachi', 24.85, 67.01),
    ],
  );

  Finder you() => find.bySemanticsLabel('You are here');
  MapCamera view(WidgetTester t) => t
      .widget<FlutterMap>(find.byType(FlutterMap, skipOffstage: false))
      .mapController!
      .camera;

  /// Shows the Home tab (0) or the Map tab (1).
  Future<void> open(WidgetTester tester, int tab) async {
    await http.runWithClient(
      () => tester.pumpWidget(
        MaterialApp(
          home: FadeIndexedStack(
            index: tab,
            children: const [SizedBox(), HeatmapView()],
          ),
        ),
      ),
      () => MockClient(
        (r) async => switch (r.url.path) {
          '/api/heatmap' => http.Response(
            jsonEncode({'markets': markets}),
            200,
          ),
          final p when p.endsWith('.png') => http.Response.bytes(
            TileProvider.transparentImage,
            200,
          ),
          _ => http.Response('{}', 404),
        },
      ),
    );
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('opening the map asks for location and shows nearby markets', (
    tester,
  ) async {
    final phone = _Phone(LocationPermission.whileInUse);
    GeolocatorPlatform.instance = phone;

    await open(tester, 0);
    expect(phone.asked, 0); // not while the Home tab is open
    final farZoom = view(tester).zoom;

    await open(tester, 1);
    expect(phone.asked, 1);
    expect(you(), findsOneWidget);
    expect(view(tester).zoom, greaterThan(farZoom + 4));
    expect(view(tester).center.latitude, closeTo(33.68, 0.02));

    await open(tester, 0);
    await open(tester, 1);
    expect(phone.asked, 1); // known by now
  });

  testWidgets('a new scan is on the map the next time it is opened', (
    tester,
  ) async {
    GeolocatorPlatform.instance = _Phone(LocationPermission.whileInUse);
    await open(tester, 1);
    final spot = find.bySemanticsLabel(RegExp('scanned around here'));
    expect(spot, findsNothing);

    markets.add(_market('Live Scan Area (33.66, 73.02)', 33.66, 73.02));
    await open(tester, 0);
    await open(tester, 1);
    expect(spot, findsOneWidget);
  });

  testWidgets('saying no keeps all cities in view', (tester) async {
    final phone = _Phone(LocationPermission.deniedForever);
    GeolocatorPlatform.instance = phone;

    await open(tester, 0);
    final before = view(tester);
    await open(tester, 1);
    expect(phone.asked, 1);
    expect(you(), findsNothing);
    expect(view(tester).zoom, before.zoom);
  });
}
