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
