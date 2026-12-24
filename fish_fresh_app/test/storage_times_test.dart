// How long the app says a fish keeps: never longer than the official advice
// for raw fish (2 days in the fridge, 2 hours outside).
import 'package:flutter_test/flutter_test.dart';

import 'package:fish_fresh_app/data/models/market_models.dart';
import 'package:fish_fresh_app/data/models/scan_result.dart';
import 'package:fish_fresh_app/ui/features/scan/scan_labels.dart';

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
    expect(verdictOf(_scan(0.95, 48, 2)), Verdict.fresh);
    expect(verdictOf(_scan(0.66, 48, 2)), Verdict.fresh);
    expect(verdictOf(_scan(0.6, 24, 1)), Verdict.eatSoon);
    expect(verdictOf(_scan(0.2, 0, 0)), Verdict.spoiled);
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
