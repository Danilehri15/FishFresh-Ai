import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../data/models/scan_result.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import '../chatbot/chatbot_view.dart';
import 'scan_labels.dart';

/// The scan report: the photo on top, then the answer in a few words.
class ResultView extends StatelessWidget {
  final ScanResponse result;
  final Uint8List? imageBytes; // null for scans opened from the history

  const ResultView({super.key, required this.result, this.imageBytes});

  static const double _photoHeight = 320;
  static const double _overlap = 32;

  @override
  Widget build(BuildContext context) {
    final rejected =
        !result.isFish ||
        result.status == 'REJECTED' ||
        result.species == null ||
        result.freshness == null;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light, // white status bar icons on the photo
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                child: Stack(
                  children: [
                    SizedBox(
                      height: _photoHeight,
                      width: double.infinity,
                      child: _photo(context),
                    ),
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(
                        top: _photoHeight - _overlap,
                      ),
                      constraints: BoxConstraints(
                        minHeight:
                            MediaQuery.of(context).size.height -
                            _photoHeight +
                            _overlap,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(32),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(18, 24, 18, 24),
                      child: SafeArea(
                        top: false,
                        child: MaxWidth(
                          child: rejected ? _noFish(context) : _report(context),
                        ),
                      ),
                    ),
                    Positioned(
                      top: MediaQuery.of(context).padding.top + 12,
                      left: 12,
                      child: PhotoButton(
                        icon: Icons.arrow_back_rounded,
                        tooltip: 'Back',
                        onPressed: () => Navigator.maybePop(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _photo(BuildContext context) {
    final sp = result.species;
    final species = sp == null || sp.isUnknownSpecies
        ? null
        : sp.predictedSpecies;
    final Widget picture;
    if (imageBytes != null) {
      Widget fallback(_, __, ___) => const ColoredBox(color: Color(0xFF05606B));
      picture = Stack(
        fit: StackFit.expand,
        children: [
          // A blurred copy fills the rest: the whole photo is always shown.
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
            child: Image.memory(
              imageBytes!,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              errorBuilder: fallback,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: _overlap),
            child: Image.memory(
              imageBytes!,
              fit: BoxFit.contain,
              gaplessPlayback: true,
              semanticLabel: 'Your photo',
              errorBuilder: fallback,
            ),
          ),
        ],
      );
    } else if (hasSpeciesPhoto(species)) {
      picture = SpeciesPhoto(species, radius: 0);
    } else {
      picture = DecoratedBox(
        decoration: const BoxDecoration(gradient: heroGradient),
        child: Center(
          child: Image.asset('assets/branding/hero_fish.png', width: 190),
        ),
      );
    }
    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          picture,
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.center,
                colors: [Color(0x73000000), Color(0x00000000)],
              ),
            ),
          ),
          if (imageBytes == null && species != null)
            const Positioned(
              right: 14,
              bottom: _overlap + 12,
              child: Pill(
                'Example photo',
                Tone(Colors.white, Color(0x8C000000)),
                fontSize: 12,
              ),
            ),
        ],
      ),
    );
  }

  // The server takes it for a drawing. It can be wrong, so we only ask for a
  // better photo.
  bool get _drawing => result.rejectionReason == 'drawing';
  bool get _unclear => result.photoNote != null;

  Widget _noFish(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Rise(
        child: Align(
          alignment: Alignment.centerLeft,
          child: Pill(
            _drawing || _unclear ? 'Not checked' : 'No fish found',
            _drawing || _unclear ? context.amberTone : context.redTone,
            icon: _drawing
                ? Icons.photo_camera_rounded
                : _unclear
                ? Icons.blur_on_rounded
                : Icons.search_off_rounded,
          ),
        ),
      ),
      const SizedBox(height: 14),
      Rise(
        index: 1,
        child: Text(
          _drawing
              ? 'Please take a clear photo'
              : _unclear
              ? 'The photo is not clear'
              : 'We could not see a fish',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: context.headingColor,
          ),
        ),
      ),
      const SizedBox(height: 6),
      Rise(
        index: 2,
        child: Text(
          _drawing
              ? 'Show the whole fish, up close and in good light.'
              : result.photoNote ??
                    'Take a close, clear photo of the whole fish.',
          style: TextStyle(fontSize: 15, color: context.mutedText),
        ),
      ),
      const SizedBox(height: 26),
      Rise(
        index: 3,
        child: ElevatedButton.icon(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.photo_camera_rounded),
          label: const Text('Try again'),
        ),
      ),
    ],
  );

  Widget _report(BuildContext context) {
    final sp = result.species!;
    final fr = result.freshness!;
    final sh = result.shelfLife;
    final mp = result.marketPrice;
    final verdict = verdictOf(result);
    final tone = verdict.tone(context);
    final spoiled = verdict == Verdict.spoiled;
    final unclear = verdict == Verdict.unclear;
    final unknown = sp.isUnknownSpecies;
    final old = DateTime.now().difference(result.scannedAt).inHours >= 24;
    final name = sp.isUnknownSpecies
        ? 'Unknown fish'
        : fishName(sp.predictedSpecies, sp.displayName);
    final local = sp.localName == 'N/A' ? '' : sp.localName;

    var i = 0;
    Widget block(Widget child, {double gap = 12}) => Padding(
      padding: EdgeInsets.only(bottom: gap),
      child: Rise(index: i++, child: child),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        block(
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 26,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                        color: context.headingColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      [
                        if (!unknown && local.isNotEmpty && local != name)
                          local,
                        if (old)
                          'scanned ${scanDay(result.scannedAt).toLowerCase()}',
                      ].join(' · '),
                      style: TextStyle(fontSize: 14, color: context.mutedText),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Pill(verdict.label, tone, icon: verdict.icon, fontSize: 15),
                  if (eatSoon(result)) ...[
                    const SizedBox(height: 6),
                    Pill(
                      'Eat soon',
                      context.amberTone,
                      icon: Icons.schedule_rounded,
                    ),
                  ],
                ],
              ),
            ],
          ),
          gap: 18,
        ),
        if (unclear)
          block(
            _Note(
              icon: Icons.blur_on_rounded,
              tone: context.amberTone,
              text: result.photoNote!,
            ),
          )
        else if (unknown)
          block(
            _Note(
              icon: Icons.help_rounded,
              tone: context.amberTone,
              text:
                  "We don't know this fish yet. We still checked if it is fresh.",
            ),
          )
        else if (sp.isUncertain)
          block(
            _Note(
              icon: Icons.photo_camera_rounded,
              tone: context.amberTone,
              text: 'Not fully sure about the name. Try a clearer photo.',
            ),
          ),
        if (spoiled)
          block(
            _Note(
              icon: Icons.no_meals_rounded,
              tone: context.redTone,
              text: 'Do not eat this fish.',
            ),
          )
        else if (sh != null && !unclear)
          block(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _TimeTile(
                      icon: Icons.ac_unit_rounded,
                      tone: context.blueTone,
                      hours: sh.refrigeratedHours,
                      where: 'in the fridge',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _TimeTile(
                      icon: Icons.thermostat_rounded,
                      tone: context.amberTone,
                      hours: sh.ambientHours,
                      where: sh.ambientHours > 1
                          ? 'outside, 1 hour in hot weather'
                          : 'outside',
                    ),
                  ),
                ],
              ),
            ),
          ),
        // A price for a fish we could not name would be a guess.
        if (mp != null && !unknown && !spoiled && !unclear) block(_PriceCard(mp)),
        block(
          MoreDetails(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!unclear) ...[
                  DetailRow(
                    'Freshness',
                    '${(fr.freshnessProbability * 100).round()}%',
                  ),
                  DetailRow('Quality', fr.qualityGrade),
                ],
                if (!unknown) ...[
                  DetailRow(
                    'Sure about the name',
                    '${sp.confidencePercent.round()}%',
                  ),
                  if (sp.scientificName != 'N/A')
                    DetailRow('Scientific name', sp.scientificName),
                ],
                if (sp.topPredictions.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    unknown ? 'Looks closest to' : 'Also compared with',
                    style: TextStyle(fontSize: 13, color: context.mutedText),
                  ),
                  const SizedBox(height: 6),
                  for (final p
                      in unknown
                          ? sp.topPredictions
                          : sp.topPredictions.where(
                              (p) => p.displayName != sp.displayName,
                            ))
                    _GuessBar(p),
                ],
                if (sh != null && !unclear && sh.recommendation.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    sh.recommendation,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.45,
                      color: context.mutedText,
                    ),
                  ),
                ],
              ],
            ),
          ),
          gap: 20,
        ),
        block(
          spoiled || unclear
              ? ElevatedButton.icon(
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(Icons.photo_camera_rounded),
                  label: Text(
                    unclear ? 'Take a clearer photo' : 'Scan another fish',
                  ),
                )
              : ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatbotView(
                        initialQuery: unknown
                            ? 'How do I store and cook a fresh fish safely?'
                            : 'How do I cook fresh $name, and how do I store it?',
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.restaurant_rounded),
                  label: const Text('How do I cook it?'),
                ),
          gap: 0,
        ),
      ],
    );
  }
}

const heroGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF0B9C8A), Color(0xFF05606B)],
);

class _Note extends StatelessWidget {
  final IconData icon;
  final Tone tone;
  final String text;
  const _Note({required this.icon, required this.tone, required this.text});

  @override
  Widget build(BuildContext context) => SoftCard(
    color: tone.bg,
    child: Row(
      children: [
        Icon(icon, color: tone.fg, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              height: 1.35,
              fontWeight: FontWeight.w600,
              color: tone.fg,
            ),
          ),
        ),
      ],
    ),
  );
}

/// "2 days in the fridge"; the number counts up when it appears.
class _TimeTile extends StatelessWidget {
  final IconData icon;
  final Tone tone;
  final int hours;
  final String where;
  const _TimeTile({
    required this.icon,
    required this.tone,
    required this.hours,
    required this.where,
  });

  @override
  Widget build(BuildContext context) {
    final (n, unit) = timeParts(hours);
    return SoftCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(icon, tone),
          const SizedBox(height: 14),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: n.toDouble()),
            duration: MediaQuery.of(context).disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => Text(
              '${v.round()} $unit',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
                color: context.headingColor,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            where,
            style: TextStyle(fontSize: 13.5, color: context.mutedText),
          ),
        ],
      ),
    );
  }
}

class _PriceCard extends StatelessWidget {
  final MarketPriceComparison price;
  const _PriceCard(this.price);

  @override
  Widget build(BuildContext context) {
    // "Rs. 450 - 650 / kg" -> 450, 650
    final n = RegExp(r'\d[\d,]*')
        .allMatches(price.fairPriceRangePkr)
        .map((m) => double.parse(m[0]!.replaceAll(',', '')))
        .toList();
    final hasRange = n.length >= 2 && n[1] > n[0];
    final rate = price.standardMarketRatePkr;
    return SoftCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconTile(Icons.sell_rounded, context.freshTone),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Fair price',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: context.mutedText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasRange
                          ? 'Rs ${n[0].round()} – ${n[1].round()} / kg'
                          : price.fairPriceRangePkr,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: context.headingColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (hasRange && rate > 0) ...[
            const SizedBox(height: 16),
            _RangeBar(
              position: ((rate - n[0]) / (n[1] - n[0])).clamp(0.0, 1.0),
              tone: context.freshTone,
            ),
            const SizedBox(height: 8),
            Text(
              'Usual price: Rs ${rate.round()}',
              style: TextStyle(fontSize: 12.5, color: context.mutedText),
            ),
          ],
        ],
      ),
    );
  }
}

class _RangeBar extends StatelessWidget {
  final double position;
  final Tone tone;
  const _RangeBar({required this.position, required this.tone});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 18,
    child: LayoutBuilder(
      builder: (_, box) => Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: tone.bg,
              borderRadius: BorderRadius.circular(9),
            ),
          ),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: position),
            duration: MediaQuery.of(context).disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (_, v, child) => Transform.translate(
              offset: Offset(v * (box.maxWidth - 18), 0),
              child: child,
            ),
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: tone.fg,
                shape: BoxShape.circle,
                border: Border.all(color: context.surfaceColor, width: 3),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _GuessBar extends StatelessWidget {
  final TopPrediction guess;
  const _GuessBar(this.guess);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        SpeciesPhoto(guess.species, size: 30, radius: 9),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            fishName(guess.species, guess.displayName),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13.5, color: context.textColor),
          ),
        ),
        SizedBox(
          width: 90,
          child: LinearProgressIndicator(
            value: (guess.confidence / 100).clamp(0.0, 1.0),
            minHeight: 6,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        SizedBox(
          width: 44,
          child: Text(
            '${guess.confidence.round()}%',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: context.mutedText,
            ),
          ),
        ),
      ],
    ),
  );
}
