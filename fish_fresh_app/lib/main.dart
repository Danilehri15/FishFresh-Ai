import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/repositories/app_provider.dart';
import 'ui/core/theme.dart';
import 'ui/core/floating_nav_bar.dart';
import 'ui/core/theme_controller.dart';
import 'ui/features/home/home_view.dart';
import 'ui/features/account/account_view.dart';
import 'ui/features/heatmap/heatmap_view.dart';
import 'ui/features/marketplace/marketplace_view.dart';
import 'ui/features/chatbot/chatbot_view.dart';
import 'ui/features/catalog/catalog_view.dart';
import 'ui/features/splash/splash_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppStateProvider()),
        ChangeNotifierProvider(create: (_) => ThemeController()),
      ],
      child: const FishFreshApp(),
    ),
  );
}

class FishFreshApp extends StatelessWidget {
  const FishFreshApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FishFresh AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: context.watch<ThemeController>().mode,
      themeAnimationDuration: const Duration(milliseconds: 400),
      home: const SplashGate(),
    );
  }
}

/// Shows the jumping-fish splash for a moment, then fades into the app.
/// The app's data starts loading behind the splash. Tap to skip.
class SplashGate extends StatefulWidget {
  const SplashGate({super.key});

  @override
  State<SplashGate> createState() => _SplashGateState();
}

class _SplashGateState extends State<SplashGate> {
  bool _done = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Start restoring the session and loading data while the splash plays.
    context.read<AppStateProvider>();
    _timer = Timer(const Duration(milliseconds: 2600), _finish);
  }

  void _finish() {
    _timer?.cancel();
    if (mounted && !_done) setState(() => _done = true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 550),
      switchInCurve: Curves.easeOut,
      child: _done
          ? const MainNavigationShell()
          : GestureDetector(
              key: const ValueKey('splash'),
              onTap: _finish,
              child: const SplashView(),
            ),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeView(),
    AccountView(),
    HeatmapView(),
    MarketHubView(),
    CatalogView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeIndexedStack(index: _currentIndex, children: _screens),
      floatingActionButton: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Color(0xFF1A237E), Color(0xFF6A1B9A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6A1B9A).withAlpha(100),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChatbotView()),
              );
            },
            child: const Center(
              child: Icon(Icons.smart_toy, color: Colors.white, size: 26),
            ),
          ),
        ),
      ),
      bottomNavigationBar: FloatingNavBar(
        selectedIndex: _currentIndex,
        onSelected: (idx) => setState(() => _currentIndex = idx),
        items: const [
          FloatingNavItem(Icons.home_outlined, Icons.home_rounded, 'Home'),
          FloatingNavItem(
            Icons.person_outline_rounded,
            Icons.person_rounded,
            'Account',
          ),
          FloatingNavItem(Icons.map_outlined, Icons.map_rounded, 'Heatmap'),
          FloatingNavItem(
            Icons.storefront_outlined,
            Icons.storefront_rounded,
            'Market',
          ),
          FloatingNavItem(
            Icons.menu_book_outlined,
            Icons.menu_book_rounded,
            'Species',
          ),
        ],
      ),
    );
  }
}
