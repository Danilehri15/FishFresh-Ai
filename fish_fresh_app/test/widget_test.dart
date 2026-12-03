// Smoke test: the app starts on the jumping-fish splash, then opens Home.
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fish_fresh_app/data/repositories/app_provider.dart';
import 'package:fish_fresh_app/main.dart';
import 'package:fish_fresh_app/ui/core/theme_controller.dart';
import 'package:fish_fresh_app/ui/features/splash/splash_view.dart';

void main() {
  testWidgets('FishFreshApp: splash, then Home', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AppStateProvider()),
          ChangeNotifierProvider(create: (_) => ThemeController()),
        ],
        child: const FishFreshApp(),
      ),
    );

    // splash first
    expect(find.byType(SplashView), findsOneWidget);
    expect(find.text('Fish Fresh'), findsOneWidget);

    // after ~2.6 s it fades into the app
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.byType(SplashView), findsNothing);
    expect(find.text('FishFresh AI'), findsWidgets);
  });
}
