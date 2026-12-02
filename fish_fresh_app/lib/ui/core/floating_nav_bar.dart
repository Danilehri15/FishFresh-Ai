import 'dart:async';

import 'package:flutter/material.dart';

import 'theme.dart';

class FloatingNavItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label; // shown in the little popup, tooltip and screen readers

  const FloatingNavItem(this.icon, this.selectedIcon, this.label);
}

/// Rounded, floating bottom tab bar: a pill with icons. The highlight slides
/// to the selected tab, its icon pops up with a small bounce, and a little
/// label popup shows the tab's name for a moment.
class FloatingNavBar extends StatefulWidget {
  final List<FloatingNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const FloatingNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  State<FloatingNavBar> createState() => _FloatingNavBarState();
}

class _FloatingNavBarState extends State<FloatingNavBar> {
  bool _showLabel = false;
  Timer? _hide;

  @override
  void didUpdateWidget(FloatingNavBar old) {
    super.didUpdateWidget(old);
    if (old.selectedIndex != widget.selectedIndex) {
      _hide?.cancel();
      setState(() => _showLabel = true);
      _hide = Timer(const Duration(milliseconds: 1300), () {
        if (mounted) setState(() => _showLabel = false);
      });
    }
  }

  @override
  void dispose() {
    _hide?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = context.isDark;
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    Duration ms(int v) =>
        reduceMotion ? Duration.zero : Duration(milliseconds: v);

    final barColor = dark ? AppTheme.darkCard : Colors.white;
    final highlight = dark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFE9EFEE);
    final selectedColor = dark ? Colors.white : const Color(0xFF111111);
    final idleColor = dark ? AppTheme.darkMuted : const Color(0xFF3A3A3A);
    final n = widget.items.length;
    final sel = widget.selectedIndex;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            height: 62,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: barColor,
              borderRadius: BorderRadius.circular(31),
              border: Border.all(
                color: dark
                    ? AppTheme.darkBorder
                    : Colors.black.withValues(alpha: 0.05),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: dark ? 0.45 : 0.12),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, box) {
                final w = box.maxWidth / n;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // sliding highlight
                    AnimatedPositioned(
                      duration: ms(320),
                      curve: Curves.easeOutCubic,
                      left: sel * w + 3,
                      top: 0,
                      bottom: 0,
                      width: w - 6,
                      child: AnimatedContainer(
                        duration: ms(220),
                        decoration: BoxDecoration(
                          color: highlight,
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        for (var i = 0; i < n; i++)
                          SizedBox(
                            width: w,
                            child: Tooltip(
                              message: widget.items[i].label,
                              child: Semantics(
                                label: widget.items[i].label,
                                selected: i == sel,
                                button: true,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(25),
                                  onTap: () => widget.onSelected(i),
                                  child: Center(
                                    // the selected icon pops up with a small bounce
                                    child: AnimatedSlide(
                                      duration: ms(450),
                                      curve: Curves.elasticOut,
                                      offset: i == sel
                                          ? const Offset(0, -0.12)
                                          : Offset.zero,
                                      child: AnimatedScale(
                                        duration: ms(450),
                                        curve: Curves.elasticOut,
                                        scale: i == sel ? 1.18 : 1.0,
                                        child: Icon(
                                          i == sel
                                              ? widget.items[i].selectedIcon
                                              : widget.items[i].icon,
                                          size: 25,
                                          color: i == sel
                                              ? selectedColor
                                              : idleColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    // little label popup above the selected tab
                    Positioned(
                      left: sel * w,
                      width: w,
                      top: -40,
                      child: IgnorePointer(
                        child: Center(
                          child: AnimatedOpacity(
                            duration: ms(200),
                            opacity: _showLabel ? 1 : 0,
                            child: AnimatedScale(
                              duration: ms(260),
                              curve: Curves.easeOutBack,
                              scale: _showLabel ? 1 : 0.6,
                              alignment: Alignment.bottomCenter,
                              child: _LabelBubble(
                                text: widget.items[sel].label,
                                dark: dark,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _LabelBubble extends StatelessWidget {
  final String text;
  final bool dark;
  const _LabelBubble({required this.text, required this.dark});

  @override
  Widget build(BuildContext context) {
    final bg = dark ? Colors.white : const Color(0xFF1F2937);
    final fg = dark ? const Color(0xFF111111) : Colors.white;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Text(
            text,
            maxLines: 1,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        // small pointer under the bubble
        CustomPaint(size: const Size(12, 6), painter: _Pointer(bg)),
      ],
    );
  }
}

class _Pointer extends CustomPainter {
  final Color color;
  _Pointer(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(p, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _Pointer old) => old.color != color;
}

/// Keeps every tab alive (like IndexedStack) but fades the new tab in with a
/// small slide in the direction of travel.
class FadeIndexedStack extends StatefulWidget {
  final int index;
  final List<Widget> children;

  const FadeIndexedStack({
    super.key,
    required this.index,
    required this.children,
  });

  @override
  State<FadeIndexedStack> createState() => _FadeIndexedStackState();
}

class _FadeIndexedStackState extends State<FadeIndexedStack>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    value: 1,
  );
  double _dir = 1; // +1: came from the left tab, -1: from the right

  @override
  void didUpdateWidget(FadeIndexedStack old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) {
      _dir = widget.index > old.index ? 1 : -1;
      if (MediaQuery.of(context).disableAnimations) {
        _c.value = 1;
      } else {
        _c.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    return FadeTransition(
      opacity: curved,
      child: AnimatedBuilder(
        animation: curved,
        builder: (context, child) => Transform.translate(
          offset: Offset(_dir * 28 * (1 - curved.value), 0),
          child: child,
        ),
        child: IndexedStack(index: widget.index, children: widget.children),
      ),
    );
  }
}
