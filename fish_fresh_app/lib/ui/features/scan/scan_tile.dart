import 'package:flutter/material.dart';

import '../../../data/models/scan_result.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import 'result_view.dart';
import 'scan_labels.dart';

/// One past scan in a list: photo, name, "Fresh, 2 days left".
class ScanTile extends StatelessWidget {
  final ScanResponse scan;
  final bool showDay;
  const ScanTile(this.scan, {super.key, this.showDay = false});

  @override
  Widget build(BuildContext context) {
    final sp = scan.species;
    final verdict = verdictOf(scan);
    return PressScale(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ResultView(result: scan)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            SpeciesPhoto(
              sp == null || sp.isUnknownSpecies ? null : sp.predictedSpecies,
              size: 52,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sp == null || sp.isUnknownSpecies
                        ? 'Unknown fish'
                        : fishName(sp.predictedSpecies, sp.displayName),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: context.textColor,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    scanSummary(scan),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: verdict.tone(context).fg,
                    ),
                  ),
                  if (eatSoon(scan)) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Eat soon',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: context.amberTone.fg,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (showDay && MediaQuery.of(context).size.width >= 360) ...[
              const SizedBox(width: 8),
              Text(
                scanDay(scan.scannedAt),
                style: TextStyle(fontSize: 12.5, color: context.mutedText),
              ),
            ],
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded, color: context.mutedText),
          ],
        ),
      ),
    );
  }
}
