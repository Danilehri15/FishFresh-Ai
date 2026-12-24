import 'package:flutter/material.dart';

import '../../../data/models/scan_result.dart';
import '../../core/theme.dart';

/// Short, plain words for a scan, shared by Home, Account and the report.
enum Verdict { fresh, eatSoon, spoiled, unclear }

/// From this freshness (0 to 1) a fish counts as fresh, below it "eat soon".
/// The server uses the same number (FRESH_FROM in ai_engine.py).
const freshFrom = 0.65;

Verdict verdictOf(ScanResponse scan) {
  if (scan.photoNote != null) return Verdict.unclear;
  if (!(scan.freshness?.isFresh ?? false)) return Verdict.spoiled;
  return scan.freshness!.freshnessProbability >= freshFrom
      ? Verdict.fresh
      : Verdict.eatSoon;
}

extension VerdictLook on Verdict {
  String get label => switch (this) {
    Verdict.fresh => 'Fresh',
    Verdict.eatSoon => 'Eat soon',
    Verdict.spoiled => 'Spoiled',
    Verdict.unclear => 'Not checked',
  };

  IconData get icon => switch (this) {
    Verdict.fresh => Icons.check_circle_rounded,
    Verdict.eatSoon => Icons.schedule_rounded,
    Verdict.spoiled => Icons.do_not_disturb_on_rounded,
    Verdict.unclear => Icons.blur_on_rounded,
  };

  Tone tone(BuildContext context) => switch (this) {
    Verdict.fresh => context.freshTone,
    Verdict.eatSoon => context.amberTone,
    Verdict.spoiled => context.redTone,
    Verdict.unclear => context.amberTone,
  };
}

/// 48 -> (2, 'days'), 24 -> (1, 'day'), 18 -> (18, 'hours')
(int, String) timeParts(int hours) {
  if (hours >= 36 || hours == 24) {
    final days = (hours / 24).round();
    return (days, days == 1 ? 'day' : 'days');
  }
  return (hours, hours == 1 ? 'hour' : 'hours');
}

/// "Fresh, 2 days left". Counts from when the fish was scanned, so an old
/// scan never claims the fish is still good.
String scanSummary(ScanResponse scan) {
  final verdict = verdictOf(scan);
  if (verdict == Verdict.spoiled || verdict == Verdict.unclear) {
    return verdict.label;
  }
  final passed = DateTime.now().difference(scan.scannedAt).inHours;
  final left = (scan.shelfLife?.refrigeratedHours ?? 0) - passed;
  if (left <= 0) return '${verdict.label} when scanned';
  final (n, unit) = timeParts(left);
  return '${verdict.label}, $n $unit left';
}

/// "Today", "Yesterday", "3 days ago", "12 Dec"
String scanDay(DateTime t) {
  final now = DateTime.now();
  final days = DateTime(
    now.year,
    now.month,
    now.day,
  ).difference(DateTime(t.year, t.month, t.day)).inDays;
  if (days <= 0) return 'Today';
  if (days == 1) return 'Yesterday';
  if (days < 7) return '$days days ago';
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${t.day} ${months[t.month - 1]}';
}
