import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryTeal = Color(0xFF00796B);
  static const Color primaryDark = Color(0xFF004D40);
  static const Color accentCyan = Color(0xFF00B4D8);
  static const Color freshGreen = Color(0xFF2E7D32);
  static const Color spoiledRed = Color(0xFFC62828);
  static const Color warningOrange = Color(0xFFE65100);
  static const Color cardBg = Colors.white;
  static const Color scaffoldBg = Color(0xFFF4F7F6);

  // Dark mode palette
  static const Color darkScaffold = Color(0xFF0E1716);
  static const Color darkCard = Color(0xFF17221F);
  static const Color darkInput = Color(0xFF1E2B28);
  static const Color darkAppBar = Color(0xFF0A2E28);
  static const Color darkBorder = Color(0xFF2C3B38);
  static const Color darkText = Color(0xFFE3ECEA);
  static const Color darkMuted = Color(0xFF9DB0AC);
  static const Color darkHeading = Color(0xFF80CBC4);
  static const Color darkPrimary = Color(0xFF26A69A);

  static ThemeData get darkTheme {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.dark);
    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryTeal,
        brightness: Brightness.dark,
        primary: darkPrimary,
        secondary: accentCyan,
        surface: darkCard,
        onSurface: darkText,
      ),
      scaffoldBackgroundColor: darkScaffold,
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme)
          .apply(bodyColor: darkText, displayColor: darkText),
      dividerColor: darkBorder,
      appBarTheme: AppBarTheme(
        backgroundColor: darkAppBar,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: darkBorder),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: darkInput,
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: darkCard,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryTeal,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryTeal,
        primary: primaryTeal,
        secondary: accentCyan,
        surface: scaffoldBg,
      ),
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      appBarTheme: AppBarTheme(
        backgroundColor: primaryDark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 2,
        shadowColor: Colors.black.withAlpha(15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryTeal,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Theme-aware colours for widgets that used fixed light-mode colours.
extension AppColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  /// Card / panel background (was Colors.white).
  Color get surfaceColor => isDark ? AppTheme.darkCard : Colors.white;

  /// Headings that were AppTheme.primaryDark (dark teal is unreadable on dark).
  Color get headingColor => isDark ? AppTheme.darkHeading : AppTheme.primaryDark;

  /// Body text (was Colors.black87).
  Color get textColor => isDark ? AppTheme.darkText : Colors.black87;

  /// Secondary text (was Colors.grey / grey[600] / grey[700]).
  Color get mutedText => isDark ? AppTheme.darkMuted : Colors.grey.shade700;

  /// Hairline borders and dividers (was Colors.grey.shade200 / 300).
  Color get borderColor => isDark ? AppTheme.darkBorder : Colors.grey.shade300;

  /// Teal used for links / accent text (primaryTeal is too dim on dark).
  Color get accentColor => isDark ? const Color(0xFF4DB6AC) : AppTheme.primaryTeal;

  /// Track behind progress bars, chips, subtle fills (was Colors.grey.shade200).
  Color get subtleFill => isDark ? AppTheme.darkInput : Colors.grey.shade200;
}
