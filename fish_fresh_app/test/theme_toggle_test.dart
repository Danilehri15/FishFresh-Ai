// The moon button switches to dark mode, spins into a sun, and is remembered.
import 'package:fish_fresh_app/data/repositories/app_provider.dart';
import 'package:fish_fresh_app/ui/core/theme.dart';
import 'package:fish_fresh_app/ui/core/theme_controller.dart';
import 'package:fish_fresh_app/ui/features/home/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('moon toggles to dark mode, turns into a sun, and is saved', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = ThemeController();
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppStateProvider()),
        ChangeNotifierProvider.value(value: controller),
      ],
      child: Builder(
        builder: (context) => MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: context.watch<ThemeController>().mode,
          home: const HomeView(),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
    expect(find.byIcon(Icons.wb_sunny_rounded), findsNothing);

    await tester.tap(find.byIcon(Icons.dark_mode_rounded));
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 50));
    expect(controller.isDark, isTrue);
    expect(find.byIcon(Icons.wb_sunny_rounded), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byIcon(Icons.dark_mode_rounded), findsNothing);
    final ctx = tester.element(find.byType(HomeView));
    expect(Theme.of(ctx).brightness, Brightness.dark);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('theme_mode'), 'dark');

    await tester.tap(find.byIcon(Icons.wb_sunny_rounded));
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 50));
    expect(controller.isDark, isFalse);
    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });
}
