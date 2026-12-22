import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/market_price_model.dart';
import '../../../data/repositories/app_provider.dart';
import '../../core/theme.dart';
import '../../core/theme_controller.dart';
import '../../core/ui_kit.dart';

class MarketView extends StatefulWidget {
  /// Inside the Market tab (no own app bar).
  final bool embedded;
  const MarketView({super.key, this.embedded = false});

  @override
  State<MarketView> createState() => _MarketViewState();
}

class _MarketViewState extends State<MarketView> {
  String _selectedCity = 'Lahore';

  static const _cities = ['Karachi', 'Lahore', 'Islamabad'];

  @override
  Widget build(BuildContext context) {
    // The list is rebuilt whenever dark mode flips, so no row keeps old colours.
    final dark = context.watch<ThemeController>().isDark;
    final state = context.watch<AppStateProvider>();
    final items = state.marketPrices;

    final body = SingleChildScrollView(
      key: ValueKey(dark),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 90),
      child: MaxWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final c in _cities)
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(c),
                              selected: _selectedCity == c,
                              onSelected: (_) =>
                                  setState(() => _selectedCity = c),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Where do these prices come from?',
                  onPressed: items.isEmpty ? null : () => _showSource(items),
                  icon: Icon(
                    Icons.info_outline_rounded,
                    color: context.mutedText,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (items.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: CircularProgressIndicator(),
                ),
              )
            else
              for (final (i, item) in items.indexed)
                Rise(index: i, child: _priceRow(item)),
          ],
        ),
      ),
    );
    if (widget.embedded) {
      return RefreshIndicator(onRefresh: state.refreshData, child: body);
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Prices')),
      body: RefreshIndicator(onRefresh: state.refreshData, child: body),
    );
  }

  Widget _priceRow(MarketPriceItem item) {
    final price = switch (_selectedCity) {
      'Karachi' => item.karachiPkr,
      'Islamabad' => item.islamabadPkr,
      _ => item.lahorePkr,
    };
    // "-1.6% (PBS Nov)" -> "-1.6%"
    final trend =
        RegExp(r'[-+]?\d+(\.\d+)?%').firstMatch(item.trend)?[0] ?? '0%';
    final change = double.tryParse(trend.replaceAll('%', '')) ?? 0;
    final tone = change > 0
        ? context.redTone
        : change < 0
        ? context.freshTone
        : context.tealTone;
    return SoftCard(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          SpeciesPhoto(item.speciesId, size: 56),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fishName(item.speciesId, item.displayName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: context.textColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Fair: ${item.fairMin} – ${item.fairMax}',
                  style: TextStyle(fontSize: 13, color: context.mutedText),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Rs $price',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: context.headingColor,
                ),
              ),
              const SizedBox(height: 4),
              Pill(
                trend.replaceAll(RegExp('[-+]'), ''),
                tone,
                icon: change > 0
                    ? Icons.arrow_upward_rounded
                    : change < 0
                    ? Icons.arrow_downward_rounded
                    : null,
                fontSize: 11,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// How the prices are made, one tap away instead of on every row.
  void _showSource(List<MarketPriceItem> items) {
    final note = items.first.priceNote;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: MaxWidth(
            width: 560,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle('About these prices'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    '${note.isEmpty ? '' : '$note. '}'
                    'Prices are per kg and are estimates. Shops may charge '
                    'more or less.',
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.5,
                      color: ctx.mutedText,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                for (final p in items)
                  if (p.priceBasis.isNotEmpty)
                    DetailRow(
                      fishName(p.speciesId, p.displayName),
                      p.priceBasis.startsWith('Estimate')
                          ? 'Estimate'
                          : p.priceBasis,
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
