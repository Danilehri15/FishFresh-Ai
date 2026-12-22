import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'theme_controller.dart';

/// App-bar button: a moon in light mode; tapping it switches to dark mode and
/// the moon spins into a sun (and back again).
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeController>();
    final isDark = theme.isDark;
    return IconButton(
      tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      onPressed: theme.toggle,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        switchInCurve: Curves.easeOutBack,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) => RotationTransition(
          turns: Tween<double>(begin: 0.5, end: 1).animate(animation),
          child: ScaleTransition(
            scale: animation,
            child: FadeTransition(opacity: animation, child: child),
          ),
        ),
        child: isDark
            ? const Icon(Icons.wb_sunny_rounded,
                key: ValueKey('sun'), color: Color(0xFFF3C35C))
            : const Icon(Icons.dark_mode_rounded,
                key: ValueKey('moon'), color: Color(0xFF5B756F)),
      ),
    );
  }
}
