import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/app_provider.dart';
import '../../core/theme.dart';
import '../../core/theme_controller.dart';

class MarketView extends StatefulWidget {
  /// Inside the Market tab (no own app bar).
  final bool embedded;
  const MarketView({super.key, this.embedded = false});

  @override
  State<MarketView> createState() => _MarketViewState();
}

class _MarketViewState extends State<MarketView> {
  String _selectedCity = 'Lahore';

  @override
  Widget build(BuildContext context) {
    // Colours come from the dark-mode switch itself (not the animated theme),
    // and the list is rebuilt whenever it flips, so no row keeps old colours.
    final dark = context.watch<ThemeController>().isDark;
    final mutedColor = dark ? AppTheme.darkMuted : Colors.grey.shade700;
    final headingColor = dark ? AppTheme.darkHeading : AppTheme.primaryDark;

    final state = context.watch<AppStateProvider>();
    final items = state.marketPrices;

    final body = SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // City Selector Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  widget.embedded ? 'Market Rates (PKR / kg)' : 'Market Rates',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: context.headingColor,
                  ),
                ),
              ),
              DropdownButton<String>(
                value: _selectedCity,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'Karachi', child: Text('Karachi')),
                  DropdownMenuItem(value: 'Lahore', child: Text('Lahore')),
                  DropdownMenuItem(
                    value: 'Islamabad',
                    child: Text('Islamabad'),
                  ),
                ],
                onChanged: (val) =>
                    setState(() => _selectedCity = val ?? 'Lahore'),
              ),
            ],
          ),

          if (items.isNotEmpty && items.first.priceNote.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, size: 14, color: mutedColor),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${items.first.priceNote}. Prices are estimates; '
                      'shops may charge more or less.',
                      style: TextStyle(fontSize: 11, color: mutedColor),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 10),

          if (items.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(40),
                child: CircularProgressIndicator(),
              ),
            )
          else
            ListView.builder(
              key: ValueKey(dark),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (_, idx) {
                final item = items[idx];
                int price = item.lahorePkr;
                if (_selectedCity == 'Karachi') price = item.karachiPkr;
                if (_selectedCity == 'Islamabad') price = item.islamabadPkr;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppTheme.primaryTeal.withValues(
                            alpha: 0.12,
                          ),
                          child: const Icon(
                            Icons.set_meal,
                            color: AppTheme.primaryTeal,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.displayName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                item.category,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: mutedColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Fair: Rs. ${item.fairMin} - ${item.fairMax} / kg',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.freshGreen,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (item.priceBasis.isNotEmpty)
                                Text(
                                  item.priceBasis.startsWith('Estimate')
                                      ? 'Base price: estimate'
                                      : 'Base price: ${item.priceBasis[0].toLowerCase()}${item.priceBasis.substring(1)}',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: mutedColor,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Rs. $price',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: headingColor,
                              ),
                            ),
                            Text(
                              item.trend,
                              style: TextStyle(
                                fontSize: 11,
                                color: item.trend.startsWith('+')
                                    ? Colors.red
                                    : Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
    if (widget.embedded) {
      return RefreshIndicator(onRefresh: state.refreshData, child: body);
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Market Prices (PKR / kg)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => state.refreshData(),
          ),
        ],
      ),
      body: body,
    );
  }
}
