// How long the app says a fish keeps: never longer than the official advice
// for raw fish (2 days in the fridge, 2 hours outside).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fish_fresh_app/data/models/market_models.dart';
import 'package:fish_fresh_app/data/models/scan_result.dart';
import 'package:fish_fresh_app/ui/core/theme.dart';
import 'package:fish_fresh_app/ui/features/scan/result_view.dart';
import 'package:fish_fresh_app/ui/features/scan/scan_labels.dart';
import 'package:fish_fresh_app/ui/features/scan/scan_tile.dart';

ScanResponse _scan(double fresh, int fridge, int outside, {int ago = 0}) =>
    ScanResponse.fromJson({
      'status': 'SUCCESS',
      'is_fish': true,
      'scanned_at': DateTime.now()
          .toUtc()
          .subtract(Duration(hours: ago))
          .toIso8601String(),
      'species_detection': {'predicted_species': 'rohu'},
      'freshness_detection': {
        'is_fresh': fresh >= 0.5,
        'freshness_probability': fresh,
      },
      'shelf_life_estimation': {
        'storage_refrigerated_hours': fridge,
        'storage_refrigerated_days': fridge / 24,
        'storage_ambient_hours': outside,
      },
    });

void main() {
  test('fresh, eat soon and spoiled', () {
    for (final (scan, verdict, soon) in [
      (_scan(0.95, 48, 2), Verdict.fresh, false),
      (_scan(0.6, 24, 1), Verdict.fresh, true),
      (_scan(0.2, 0, 0), Verdict.spoiled, false),
      // Scanned yesterday: less than a day left. Then its time is over.
      (_scan(0.95, 48, 2, ago: 30), Verdict.fresh, true),
      (_scan(0.95, 48, 2, ago: 72), Verdict.fresh, false),
      // A phone whose clock is behind
      (_scan(0.6, 24, 1, ago: -3), Verdict.fresh, true),
    ]) {
      expect(verdictOf(scan), verdict, reason: scanSummary(scan));
      expect(eatSoon(scan), soon, reason: scanSummary(scan));
    }
  });

  testWidgets('"Eat soon" stands below "Fresh" in the report', (tester) async {
    Future<void> open(ScanResponse scan) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: ResultView(key: UniqueKey(), result: scan),
        ),
      );
      await tester.pumpAndSettle();
    }

    await open(_scan(0.6, 24, 1));
    final fresh = tester.getRect(find.text('Fresh'));
    final soon = tester.getRect(find.text('Eat soon'));
    expect(soon.top, greaterThan(fresh.bottom));
    expect(find.text('Spoiled'), findsNothing);

    await open(_scan(0.95, 48, 2));
    expect(find.text('Fresh'), findsOneWidget);
    expect(find.text('Eat soon'), findsNothing);

    await open(_scan(0.2, 0, 0));
    expect(find.text('Spoiled'), findsOneWidget);
    expect(find.text('Fresh'), findsNothing);
    expect(find.text('Eat soon'), findsNothing);
  });

  testWidgets('a photo taken for a drawing only asks for a clear one', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ResultView(
          result: ScanResponse.fromJson({
            'status': 'REJECTED',
            'is_fish': false,
            'reason': 'drawing',
          }),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Please take a clear photo'), findsOneWidget);
    expect(find.text('Not checked'), findsOneWidget);
    expect(find.textContaining('drawing'), findsNothing);
    expect(find.text('Not a real fish'), findsNothing);
  });

  testWidgets('and in the list of scans', (tester) async {
    Future<void> show(ScanResponse scan) => tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(body: ScanTile(scan)),
      ),
    );

    await show(_scan(0.6, 24, 1));
    expect(
      tester.getRect(find.text('Eat soon')).top,
      greaterThanOrEqualTo(
        tester.getRect(find.text('Fresh, 1 day left')).bottom,
      ),
    );

    // Its time is over, so "soon" would be wrong.
    await show(_scan(0.6, 24, 1, ago: 30));
    expect(find.text('Fresh when scanned'), findsOneWidget);
    expect(find.text('Eat soon'), findsNothing);
  });

  test('scans saved with the old, too long times are corrected', () {
    final old = _scan(0.95, 168, 18);
    expect(old.shelfLife!.refrigeratedHours, 48);
    expect(old.shelfLife!.ambientHours, 2);
    expect(scanSummary(old), 'Fresh, 2 days left');
    expect(scanSummary(_scan(0.95, 168, 18, ago: 72)), 'Fresh when scanned');
  });

  test('words for the time', () {
    expect(timeParts(48), (2, 'days'));
    expect(timeParts(24), (1, 'day'));
    expect(timeParts(2), (2, 'hours'));
    expect(timeParts(1), (1, 'hour'));
  });

  test('a listing checked before the correction', () {
    expect(AiCheck.fromJson({'shelf_life_days': 6.8}).shelfLifeDays, 2);
    expect(AiCheck.fromJson({'shelf_life_days': 1}).shelfLifeDays, 1);
    expect(AiCheck.fromJson({}).shelfLifeDays, isNull);
  });
}
