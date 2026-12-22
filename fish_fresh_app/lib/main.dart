import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'data/repositories/app_provider.dart';
import 'ui/core/theme.dart';
import 'ui/core/floating_nav_bar.dart';
import 'ui/core/theme_controller.dart';
import 'ui/core/ui_kit.dart';
import 'ui/features/home/home_view.dart';
import 'ui/features/account/account_view.dart';
import 'ui/features/heatmap/heatmap_view.dart';
import 'ui/features/marketplace/marketplace_view.dart';
import 'ui/features/chatbot/chatbot_view.dart';
import 'ui/features/catalog/catalog_view.dart';
import 'ui/features/scan/result_view.dart' show heroGradient;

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
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        // status bar icons that show on the light / dark background
        value: Theme.of(context).brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        child: child!,
      ),
      home: const MainNavigationShell(),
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
      floatingActionButton: PressScale(
        semanticLabel: 'Ask the fish helper',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChatbotView()),
        ),
        child: Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(21),
            gradient: heroGradient,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF05606B).withValues(alpha: 0.32),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(
            Icons.smart_toy_rounded,
            color: Colors.white,
            size: 27,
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
          FloatingNavItem(Icons.map_outlined, Icons.map_rounded, 'Map'),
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
