import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'theme.dart';

/// Shrinks a little while pressed, so taps feel physical.
class PressScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final String? semanticLabel;
  const PressScale({
    super.key,
    required this.child,
    this.onTap,
    this.semanticLabel,
  });

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _down = false;

  void _set(bool v) {
    if (mounted && _down != v) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.onTap == null) return widget.child;
    final still = MediaQuery.of(context).disableAnimations;
    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          onTapDown: (_) => _set(true),
          onTapUp: (_) => _set(false),
          onTapCancel: () => _set(false),
          child: AnimatedScale(
            scale: _down && !still ? 0.97 : 1,
            duration: const Duration(milliseconds: 130),
            curve: Curves.easeOut,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// The app's card: rounded, no border, no shadow.
class SoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final Color? color;
  final VoidCallback? onTap;

  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.margin = EdgeInsets.zero,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: margin,
    child: PressScale(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? context.surfaceColor,
          borderRadius: BorderRadius.circular(22),
        ),
        // lets ripples of rows and switches show on the card
        child: Material(type: MaterialType.transparency, child: child),
      ),
    ),
  );
}

/// Small rounded square with an icon.
class IconTile extends StatelessWidget {
  final IconData icon;
  final Tone tone;
  final double size;
  const IconTile(this.icon, this.tone, {super.key, this.size = 40});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: tone.bg,
      borderRadius: BorderRadius.circular(size / 3),
    ),
    child: Icon(icon, color: tone.fg, size: size * 0.52),
  );
}

/// Rounded label such as "Fresh".
class Pill extends StatelessWidget {
  final String text;
  final Tone tone;
  final IconData? icon;
  final double fontSize;
  const Pill(this.text, this.tone, {super.key, this.icon, this.fontSize = 13});

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: fontSize * 0.85,
      vertical: fontSize * 0.42,
    ),
    decoration: BoxDecoration(
      color: tone.bg,
      borderRadius: BorderRadius.circular(99),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: fontSize + 3, color: tone.fg),
          SizedBox(width: fontSize * 0.35),
        ],
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              color: tone.fg,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Section heading with an optional value or link on the right.
class SectionTitle extends StatelessWidget {
  final String text;
  final Widget? trailing;
  const SectionTitle(this.text, {super.key, this.trailing});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
    child: Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: context.headingColor,
            ),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

/// Fades a block in while it rises; [index] staggers a list of blocks.
class Rise extends StatelessWidget {
  final Widget child;
  final int index;
  const Rise({super.key, required this.child, this.index = 0});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;
    return child
        .animate(delay: (60 * index.clamp(0, 8)).ms)
        .fadeIn(duration: 380.ms, curve: Curves.easeOut)
        .moveY(begin: 18, end: 0, duration: 460.ms, curve: Curves.easeOutCubic);
  }
}

/// Keeps content readable on wide screens (the website on a computer).
class MaxWidth extends StatelessWidget {
  final Widget child;
  final double width;
  const MaxWidth({super.key, required this.child, this.width = 640});

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width),
      child: child,
    ),
  );
}

/// The 13 species: one short name everywhere, and a photo in assets/species.
const _speciesNames = {
  'rohu': 'Rohu',
  'sufaid_rohu': 'Silver Barb',
  'tilapia': 'Nile Tilapia',
  'sulemani': 'Sulemani',
  'pomfret': 'Poplet',
  'salmon': 'Atlantic Salmon',
  'anchovy': 'European Anchovy',
  'horsemackerel': 'Horse Mackerel',
  'catla': 'Thaila',
  'mushka': 'Mushka',
  'palla': 'Palla',
  'surmai': 'Surmai',
  'trout': 'Trout',
};

/// The app's own name for a species, else the server's name without the part
/// in brackets.
String fishName(String? speciesId, String serverName) =>
    _speciesNames[speciesId] ?? serverName.split(' (').first.trim();

bool hasSpeciesPhoto(String? id) => _speciesNames.containsKey(id);

/// Photo of a species (null/unknown shows a fish icon).
class SpeciesPhoto extends StatelessWidget {
  final String? speciesId;
  final double? size;
  final double radius;
  const SpeciesPhoto(this.speciesId, {super.key, this.size, this.radius = 16});

  @override
  Widget build(BuildContext context) {
    final known = hasSpeciesPhoto(speciesId);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: size,
        height: size,
        child: known
            ? Image.asset(
                'assets/species/$speciesId.jpg',
                fit: BoxFit.cover,
                filterQuality: FilterQuality.medium,
                excludeFromSemantics: true,
              )
            : ColoredBox(
                color: context.subtleFill,
                child: Icon(
                  Icons.question_mark_rounded,
                  color: context.mutedText,
                  size: (size ?? 60) * 0.42,
                ),
              ),
      ),
    );
  }
}

/// Round translucent button used on top of photos.
class PhotoButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  const PhotoButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onPressed,
    style: IconButton.styleFrom(
      backgroundColor: Colors.black.withValues(alpha: 0.38),
      foregroundColor: Colors.white,
      fixedSize: const Size(44, 44),
    ),
    icon: Icon(icon, size: 22),
  );
}

/// "More details" row that unfolds [child] smoothly.
class MoreDetails extends StatefulWidget {
  final String label;
  final Widget child;
  const MoreDetails({
    super.key,
    this.label = 'More details',
    required this.child,
  });

  @override
  State<MoreDetails> createState() => _MoreDetailsState();
}

class _MoreDetailsState extends State<MoreDetails> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    final time = still ? Duration.zero : const Duration(milliseconds: 280);
    return SoftCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: context.textColor,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _open ? 0.5 : 0,
                    duration: time,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: context.mutedText,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: time,
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _open
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: widget.child,
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// Label on the left, value on the right.
class DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const DetailRow(this.label, this.value, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: context.mutedText)),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: context.textColor,
            ),
          ),
        ),
      ],
    ),
  );
}

/// A pill that opens a short menu, e.g. to choose a city.
class MenuPill extends StatelessWidget {
  final IconData icon;
  final String value;
  final Map<String, String> options;
  final ValueChanged<String> onSelected;
  const MenuPill({
    super.key,
    required this.icon,
    required this.value,
    required this.options,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: PopupMenuButton<String>(
      tooltip: '',
      initialValue: value,
      position: PopupMenuPosition.under,
      onSelected: onSelected,
      itemBuilder: (_) => [
        for (final e in options.entries)
          PopupMenuItem(value: e.key, child: Text(e.value)),
      ],
      child: Container(
        height: 42,
        padding: const EdgeInsets.only(left: 12, right: 8),
        decoration: BoxDecoration(
          color: context.surfaceColor,
          borderRadius: BorderRadius.circular(99),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: context.accentColor),
            const SizedBox(width: 7),
            Text(
              options[value] ?? value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: context.textColor,
              ),
            ),
            Icon(
              Icons.arrow_drop_down_rounded,
              size: 20,
              color: context.mutedText,
            ),
          ],
        ),
      ),
    ),
  );
}

/// For text fields with a maximum length: no "0/300" under the box.
Widget? hideCounter(
  BuildContext context, {
  required int currentLength,
  required bool isFocused,
  required int? maxLength,
}) => null;

/// The fish on a green card (use inside a Stack). It keeps clear of the card's
/// right edge, and shrinks on narrow phones so it doesn't cover the text.
class HeroFish extends StatelessWidget {
  static const _edgeGap = 22.0;

  final double maxWidth;
  final double textWidth;
  final Widget child;
  const HeroFish({
    super.key,
    required this.maxWidth,
    required this.textWidth,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Positioned.fill(
    child: LayoutBuilder(
      builder: (context, box) => Padding(
        padding: const EdgeInsets.only(right: _edgeGap),
        child: Align(
          alignment: const Alignment(1, 0.2),
          child: SizedBox(
            width: (box.maxWidth - textWidth - _edgeGap).clamp(
              110.0,
              maxWidth,
            ),
            child: child,
          ),
        ),
      ),
    ),
  );
}
