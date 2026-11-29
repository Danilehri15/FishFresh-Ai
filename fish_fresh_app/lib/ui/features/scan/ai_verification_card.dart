import 'package:flutter/material.dart';

import '../../../data/models/scan_result.dart';
import '../../core/theme.dart';

/// Shows whether Gemini confirmed or corrected the on-device models.
class AiVerificationCard extends StatelessWidget {
  final AiVerification ai;
  const AiVerificationCard({super.key, required this.ai});

  @override
  Widget build(BuildContext context) {
    final Color color;
    final IconData icon;
    final String title;
    if (!ai.available) {
      color = Colors.grey.shade700;
      icon = Icons.cloud_off_outlined;
      title = 'AI cross-check unavailable';
    } else if (ai.corrected || ai.rescuedFromGatekeeper) {
      color = const Color(0xFF1967D2);
      icon = Icons.auto_fix_high;
      title = 'Corrected by AI verification';
    } else {
      color = AppTheme.freshGreen;
      icon = Icons.verified;
      title = 'AI verified';
    }

    final changes = <String>[
      if (ai.speciesCorrected && ai.modelSpeciesName != null)
        'Species: on-device model said ${ai.modelSpeciesName}'
            '${ai.modelSpeciesConfidence != null ? ' (${ai.modelSpeciesConfidence!.toStringAsFixed(0)}%)' : ''}',
      if (ai.freshnessCorrected && ai.modelIsFresh != null)
        'Freshness: on-device model said ${ai.modelIsFresh! ? 'Fresh' : 'Spoiled'}',
      if (ai.rescuedFromGatekeeper) 'Fish detected by AI after the image filter missed it',
    ];

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title,
                    style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14)),
              ),
              Text(ai.provider,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
            ],
          ),
          if (!ai.available) ...[
            const SizedBox(height: 4),
            Text('Showing the on-device model result.',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
          ],
          for (final c in changes)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text('• $c', style: const TextStyle(fontSize: 12)),
            ),
          if (ai.note != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(ai.note!,
                  style: const TextStyle(fontSize: 12, color: AppTheme.warningOrange)),
            ),
          if (ai.reasoning.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(ai.reasoning, style: TextStyle(fontSize: 12, color: Colors.grey.shade800)),
          ],
          if (ai.visualEvidence.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final e in ai.visualEvidence)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(e, style: const TextStyle(fontSize: 11)),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
