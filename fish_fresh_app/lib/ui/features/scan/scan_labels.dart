import 'dart:math' show max;

import 'package:flutter/material.dart';

import '../../../data/models/scan_result.dart';
import '../../core/theme.dart';

/// Short, plain words for a scan, shared by Home, Account and the report.
enum Verdict { fresh, spoiled, unclear }

Verdict verdictOf(ScanResponse scan) {
  if (scan.photoNote != null) return Verdict.unclear;
  final fresh = scan.freshness?.isFresh ?? false;
  return fresh ? Verdict.fresh : Verdict.spoiled;
}

/// Fresh, but with one day or less left: "Eat soon" goes below "Fresh".
bool eatSoon(ScanResponse scan) {
  final left = hoursLeft(scan);
  return verdictOf(scan) == Verdict.fresh && left > 0 && left <= 24;
}

extension VerdictLook on Verdict {
  String get label => switch (this) {
    Verdict.fresh => 'Fresh',
    Verdict.spoiled => 'Spoiled',
    Verdict.unclear => 'Not checked',
  };

  IconData get icon => switch (this) {
    Verdict.fresh => Icons.check_circle_rounded,
    Verdict.spoiled => Icons.do_not_disturb_on_rounded,
    Verdict.unclear => Icons.blur_on_rounded,
  };

  Tone tone(BuildContext context) => switch (this) {
    Verdict.fresh => context.freshTone,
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

/// Fridge hours left, counted from when the fish was scanned.
int hoursLeft(ScanResponse scan) {
  final passed = DateTime.now().difference(scan.scannedAt).inHours;
  return (scan.shelfLife?.refrigeratedHours ?? 0) - max(0, passed);
}

/// "Fresh, 2 days left". An old scan never claims the fish is still good.
String scanSummary(ScanResponse scan) {
  final verdict = verdictOf(scan);
  if (verdict != Verdict.fresh) return verdict.label;
  final left = hoursLeft(scan);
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
