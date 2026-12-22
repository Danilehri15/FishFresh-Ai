// Smoke test: the app opens on Home.
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fish_fresh_app/data/repositories/app_provider.dart';
import 'package:fish_fresh_app/main.dart';
import 'package:fish_fresh_app/ui/core/theme_controller.dart';

void main() {
  testWidgets('FishFreshApp opens on Home', (WidgetTester tester) async {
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
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Is your\nfish fresh?'), findsWidgets);
  });
}
