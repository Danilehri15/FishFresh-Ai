import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/app_provider.dart';
import '../../core/theme.dart';
import '../../core/theme_controller.dart';
import '../../core/theme_toggle.dart';
import '../../core/ui_kit.dart';
import '../catalog/species_info.dart';
import '../scan/result_view.dart' show heroGradient;
import '../scan/scan_tile.dart';
import '../scan/scanner_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    context.watch<ThemeController>(); // recolour when dark mode flips
    final sub = state.subscription;
    final left = sub?.scansRemainingToday ?? 20;
    final unlimited = (sub?.isPremium ?? false) || '$left' == 'UNLIMITED';
    final recent = state.scanHistory.take(3).toList();
    final name = state.isLoggedIn ? state.userName.split(' ').first : '';

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: state.refreshData,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
            children: [
              MaxWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Rise(child: _header(context, name, state)),
                    const SizedBox(height: 18),
                    Rise(
                      index: 1,
                      child: _HeroCard(
                        badge: unlimited
                            ? 'Unlimited scans'
                            : '$left ${'$left' == '1' ? 'scan' : 'scans'} left today',
                        premium: unlimited,
                      ),
                    ),
                    const SizedBox(height: 26),
                    Rise(
                      index: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionTitle('Recent'),
                          SoftCard(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: recent.isEmpty
                                ? const _NoScans()
                                : Column(
                                    children: [
                                      for (final scan in recent) ScanTile(scan),
                                    ],
                                  ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    const Rise(index: 3, child: _SpeciesStrip()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context, String name, AppStateProvider state) {
    return Row(
      children: [
        Image.asset(
          'assets/branding/app_logo.png',
          width: 46,
          height: 46,
          filterQuality: FilterQuality.medium,
          semanticLabel: 'Fish Fresh logo',
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _greeting(),
                style: TextStyle(fontSize: 13.5, color: context.mutedText),
              ),
              Text(
                name.isEmpty ? 'Fish Fresh' : name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 23,
                  height: 1.25,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: context.headingColor,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: state.refreshData,
          icon: Icon(Icons.refresh_rounded, color: context.mutedText),
        ),
        const ThemeToggleButton(),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  final String badge;
  final bool premium;
  const _HeroCard({required this.badge, required this.premium});

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    Widget fish = Image.asset(
      'assets/branding/hero_fish.png',
      width: 178,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
    );
    if (!still) {
      fish = fish
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .moveY(begin: -7, end: 7, duration: 2200.ms, curve: Curves.easeInOut)
          .rotate(
            begin: -0.012,
            end: 0.012,
            duration: 2200.ms,
            curve: Curves.easeInOut,
          );
    }
    Widget bubble(double size, double alpha) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: alpha),
      ),
    );

    return PressScale(
      semanticLabel: 'Scan a fish',
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ScannerView()),
      ),
      child: Container(
        height: 236,
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: heroGradient,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          children: [
            Positioned(right: -50, top: -60, child: bubble(210, 0.07)),
            Positioned(right: 150, bottom: -46, child: bubble(110, 0.06)),
            Positioned(right: 22, top: 30, child: bubble(12, 0.28)),
            Positioned(right: 44, top: 54, child: bubble(7, 0.28)),
            Positioned(right: -4, bottom: 28, child: fish),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Pill(
                    badge,
                    Tone(Colors.white, Colors.white.withValues(alpha: 0.18)),
                    icon: premium
                        ? Icons.workspace_premium_rounded
                        : Icons.bolt_rounded,
                    fontSize: 12.5,
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Is your\nfish fresh?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      height: 1.15,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.7,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.photo_camera_rounded,
                          size: 20,
                          color: Color(0xFF00695C),
                        ),
                        SizedBox(width: 9),
                        Text(
                          'Scan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF00695C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoScans extends StatelessWidget {
  const _NoScans();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(14),
    child: Row(
      children: [
        IconTile(Icons.history_rounded, context.tealTone, size: 46),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            'Your scans will show up here',
            style: TextStyle(fontSize: 14.5, color: context.mutedText),
          ),
        ),
      ],
    ),
  );
}

/// The 8 species the app knows, as a swipeable row of photos.
class _SpeciesStrip extends StatelessWidget {
  const _SpeciesStrip();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SectionTitle('Fish we know'),
      SizedBox(
        height: 112,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          itemCount: speciesCatalog.length,
          separatorBuilder: (_, _) => const SizedBox(width: 14),
          itemBuilder: (_, i) => _SpeciesDot(speciesCatalog[i]),
        ),
      ),
    ],
  );
}

/// Its own widget, so its colours follow dark mode.
class _SpeciesDot extends StatelessWidget {
  final SpeciesInfo s;
  const _SpeciesDot(this.s);

  @override
  Widget build(BuildContext context) => PressScale(
    onTap: () => showSpeciesSheet(context, s),
    child: SizedBox(
      width: 78,
      child: Column(
        children: [
          SpeciesPhoto(s.id, size: 78, radius: 24),
          const SizedBox(height: 8),
          Text(
            s.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: context.textColor,
            ),
          ),
        ],
      ),
    ),
  );
}
