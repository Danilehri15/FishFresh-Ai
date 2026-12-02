import 'package:flutter/material.dart';

import 'theme.dart';

class FloatingNavItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label; // tooltip + screen readers (the bar shows icons only)

  const FloatingNavItem(this.icon, this.selectedIcon, this.label);
}

/// Rounded, floating bottom tab bar: a pill with icons, and a soft rounded
/// highlight behind the selected tab.
class FloatingNavBar extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final dark = context.isDark;
    final barColor = dark ? AppTheme.darkCard : Colors.white;
    final highlight = dark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFE9EFEE);
    final selectedColor = dark ? Colors.white : const Color(0xFF111111);
    final idleColor = dark ? AppTheme.darkMuted : const Color(0xFF3A3A3A);

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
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
            child: Row(
              children: [
                for (var i = 0; i < items.length; i++)
                  Expanded(
                    child: Tooltip(
                      message: items[i].label,
                      child: Semantics(
                        label: items[i].label,
                        selected: i == selectedIndex,
                        button: true,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(25),
                          onTap: () => onSelected(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOut,
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            decoration: BoxDecoration(
                              color: i == selectedIndex
                                  ? highlight
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            alignment: Alignment.center,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 180),
                              child: Icon(
                                i == selectedIndex
                                    ? items[i].selectedIcon
                                    : items[i].icon,
                                key: ValueKey(i == selectedIndex),
                                size: 26,
                                color: i == selectedIndex
                                    ? selectedColor
                                    : idleColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
