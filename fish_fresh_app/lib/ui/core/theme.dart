import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

class AppTheme {
  static const String fontFamily = 'PlusJakartaSans';

  static const Color primaryTeal = Color(0xFF00796B);
  static const Color primaryDark = Color(0xFF0D2B27); // headings on light
  static const Color accentCyan = Color(0xFF0A93B5);
  static const Color freshGreen = Color(0xFF0E7F52);
  static const Color spoiledRed = Color(0xFFD23F2C);
  static const Color warningOrange = Color(0xFF946200);
  static const Color cardBg = Colors.white;
  static const Color scaffoldBg = Color(0xFFF3F8F6);

  // Light mode helpers
  static const Color lightText = Color(0xFF0D2B27);
  static const Color lightMuted = Color(0xFF5B756F);
  static const Color lightLine = Color(0xFFE2ECE9);
  static const Color lightInput = Color(0xFFE7F0ED);

  // Dark mode palette
  static const Color darkScaffold = Color(0xFF0C1514);
  static const Color darkCard = Color(0xFF162220);
  static const Color darkInput = Color(0xFF1F2E2B);
  static const Color darkBorder = Color(0xFF23322F);
  static const Color darkText = Color(0xFFEAF4F1);
  static const Color darkMuted = Color(0xFF93ACA6);
  static const Color darkHeading = Color(0xFFEAF4F1);
  static const Color darkPrimary = Color(0xFF4FD1BD);

  static ThemeData get darkTheme => _build(Brightness.dark);
  static ThemeData get lightTheme => _build(Brightness.light);

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final bg = dark ? darkScaffold : scaffoldBg;
    final card = dark ? darkCard : cardBg;
    final text = dark ? darkText : lightText;
    final muted = dark ? darkMuted : lightMuted;
    final line = dark ? darkBorder : lightLine;
    final input = dark ? darkInput : lightInput;
    final accent = dark ? darkPrimary : primaryTeal;

    TextStyle font(double size, FontWeight weight, Color color) => TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
    RoundedRectangleBorder round(double r) =>
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(r));
    // filled boxes with the label inside; a line shows focus and errors
    UnderlineInputBorder field([Color? side]) => UnderlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: side == null
          ? BorderSide.none
          : BorderSide(color: side, width: 1.6),
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: fontFamily,
    );
    return base.copyWith(
      colorScheme:
          ColorScheme.fromSeed(
            seedColor: primaryTeal,
            brightness: brightness,
          ).copyWith(
            primary: accent,
            onPrimary: dark ? darkScaffold : Colors.white,
            secondary: accentCyan,
            surface: card,
            onSurface: text,
            onSurfaceVariant: muted,
            surfaceContainerLowest: card,
            surfaceContainerLow: card,
            surfaceContainer: card,
            surfaceContainerHigh: card,
            surfaceContainerHighest: input,
            outline: muted,
            outlineVariant: line,
            surfaceTint: Colors.transparent,
          ),
      scaffoldBackgroundColor: bg,
      canvasColor: card,
      textTheme: base.textTheme.apply(bodyColor: text, displayColor: text),
      dividerColor: line,
      dividerTheme: DividerThemeData(color: line, thickness: 1, space: 1),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: SmoothPageTransitions(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: SmoothPageTransitions(),
          TargetPlatform.macOS: SmoothPageTransitions(),
          TargetPlatform.linux: SmoothPageTransitions(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 18,
        titleTextStyle: font(22, FontWeight.w800, text),
        iconTheme: IconThemeData(color: text),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: round(22),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: muted,
        shape: round(22),
        titleTextStyle: font(15, FontWeight.w700, text),
        subtitleTextStyle: font(13, FontWeight.w500, muted),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: input,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 11,
        ),
        border: field(),
        enabledBorder: field(),
        disabledBorder: field(),
        focusedBorder: field(accent),
        errorBorder: field(spoiledRed),
        focusedErrorBorder: field(spoiledRed),
        labelStyle: TextStyle(color: muted),
        hintStyle: TextStyle(color: muted),
        prefixIconColor: muted,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryTeal,
          foregroundColor: Colors.white,
          disabledBackgroundColor: input,
          disabledForegroundColor: muted,
          elevation: 0,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: round(18),
          textStyle: font(15.5, FontWeight.w700, Colors.white),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryTeal,
          foregroundColor: Colors.white,
          disabledBackgroundColor: input,
          disabledForegroundColor: muted,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: round(16),
          textStyle: font(15, FontWeight.w700, Colors.white),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: accent,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          side: BorderSide(color: line, width: 1.4),
          shape: round(16),
          textStyle: font(15, FontWeight.w700, accent),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          shape: round(14),
          textStyle: font(14, FontWeight.w700, accent),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: card,
        selectedColor: accent.withValues(alpha: dark ? 0.24 : 0.14),
        side: BorderSide.none,
        shape: const StadiumBorder(),
        labelStyle: font(13, FontWeight.w600, text),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        showCheckmark: false,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: text,
        unselectedLabelColor: muted,
        labelStyle: font(14, FontWeight.w700, text),
        unselectedLabelStyle: font(14, FontWeight.w600, muted),
        dividerColor: Colors.transparent,
        indicatorColor: accent,
        indicatorSize: TabBarIndicatorSize.label,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: round(28),
        titleTextStyle: font(20, FontWeight.w800, text),
        contentTextStyle: font(14, FontWeight.w500, muted),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        showDragHandle: true,
        dragHandleColor: line,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: card,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shadowColor: Colors.black26,
        shape: round(18),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryTeal,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: round(20),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: accent,
        linearTrackColor: input,
      ),
    );
  }
}

/// New screens fade in while rising slightly; the old one fades back.
/// Nothing moves when the phone asks for reduced motion.
class SmoothPageTransitions extends PageTransitionsBuilder {
  const SmoothPageTransitions();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 360);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.of(context).disableAnimations) return child;
    final enter = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    return FadeTransition(
      opacity: enter,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(enter),
        child: child,
      ),
    );
  }
}

/// Theme-aware colours for widgets that used fixed light-mode colours.
extension AppColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  /// Card / panel background.
  Color get surfaceColor => isDark ? AppTheme.darkCard : Colors.white;

  /// Headings.
  Color get headingColor => isDark ? AppTheme.darkHeading : AppTheme.lightText;

  /// Body text.
  Color get textColor => isDark ? AppTheme.darkText : AppTheme.lightText;

  /// Secondary text.
  Color get mutedText => isDark ? AppTheme.darkMuted : AppTheme.lightMuted;

  /// Hairline borders and dividers.
  Color get borderColor => isDark ? AppTheme.darkBorder : AppTheme.lightLine;

  /// Teal used for links / accent text.
  Color get accentColor => isDark ? AppTheme.darkPrimary : AppTheme.primaryTeal;

  /// Track behind progress bars, chips, subtle fills.
  Color get subtleFill => isDark ? AppTheme.darkInput : AppTheme.lightInput;

  // Meaning colours: text/icon colour + its soft background.
  Tone get freshTone => isDark
      ? const Tone(Color(0xFF4ADE9F), Color(0xFF12382A))
      : const Tone(AppTheme.freshGreen, Color(0xFFDCF5EA));
  Tone get blueTone => isDark
      ? const Tone(Color(0xFF5CCBE8), Color(0xFF11323C))
      : const Tone(Color(0xFF08738E), Color(0xFFDCF2F8));
  Tone get amberTone => isDark
      ? const Tone(Color(0xFFF3C35C), Color(0xFF392C10))
      : const Tone(AppTheme.warningOrange, Color(0xFFFDF1D3));
  Tone get redTone => isDark
      ? const Tone(Color(0xFFFF8A78), Color(0xFF3D1B17))
      : const Tone(AppTheme.spoiledRed, Color(0xFFFFE6E1));
  Tone get tealTone => Tone(accentColor, subtleFill);
}

/// A text/icon colour and the soft background that goes with it.
class Tone {
  final Color fg;
  final Color bg;
  const Tone(this.fg, this.bg);
}
