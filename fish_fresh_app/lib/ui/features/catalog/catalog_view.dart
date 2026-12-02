import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../core/theme_controller.dart';

class CatalogView extends StatelessWidget {
  const CatalogView({super.key});

  final List<Map<String, String>> _speciesList = const [
    {
      "name": "Rohu",
      "urdu": "Rahu / Rohu Mach",
      "scientific": "Labeo rohita",
      "habitat": "Freshwater Major Carp (Indus River Basin)",
      "price": "Rs. 750 / kg",
      "desc": "Pakistan's most popular freshwater fish. Highly esteemed for its firm texture, rich protein, and delicate sweet flavor."
    },
    {
      "name": "Sufaid Rohu",
      "urdu": "Sufaid Rahu / Silver Carp",
      "scientific": "Hypophthalmichthys molitrix",
      "habitat": "Freshwater Aquaculture",
      "price": "Rs. 600 / kg",
      "desc": "Silvery major carp farmed across Punjab and Sindh aquaculture facilities. Lean meat, mild flavor."
    },
    {
      "name": "Dayya / Nile Tilapia",
      "urdu": "Dayya",
      "scientific": "Oreochromis niloticus",
      "habitat": "Freshwater Cichlid",
      "price": "Rs. 550 / kg",
      "desc": "Hardy, mild-flavored freshwater fish. Highly versatile for pan frying and quick curry preparation."
    },
    {
      "name": "Sulemani",
      "urdu": "Sulemani / Milkfish",
      "scientific": "Chanos chanos",
      "habitat": "Coastal Marine & Brackish",
      "price": "Rs. 850 / kg",
      "desc": "Prized coastal marine fish with shimmering silver scales and tender, omega-3 rich white meat."
    },
    {
      "name": "Poplet",
      "urdu": "Poplet / Silver Pomfret",
      "scientific": "Pampus argenteus",
      "habitat": "Premium Marine (Arabian Sea)",
      "price": "Rs. 1,600 / kg",
      "desc": "Pakistan's premium diamond-shaped marine fish. Tender buttery flesh, single central bone structure, and exquisite taste."
    },
    {
      "name": "Atlantic Salmon",
      "urdu": "Salmon",
      "scientific": "Salmo salar",
      "habitat": "Imported Cold-water Marine",
      "price": "Rs. 2,800 / kg",
      "desc": "World renowned for rich omega-3 oils, vibrant orange-pink flesh, and succulent flaky texture."
    },
    {
      "name": "European Anchovy",
      "urdu": "Hamsi",
      "scientific": "Engraulis encrasicolus",
      "habitat": "Marine Pelagic Forage",
      "price": "Rs. 450 / kg",
      "desc": "Small silver forage fish. Deep umami savory flavor, packed with calcium, traditionally pan fried crispy."
    },
    {
      "name": "Horse Mackerel",
      "urdu": "Istavrit",
      "scientific": "Trachurus trachurus",
      "habitat": "Pelagic Marine Fish",
      "price": "Rs. 650 / kg",
      "desc": "Fast pelagic fish with firm dark meat and distinct lateral scutes. Ideal for grilling, pan-searing, and smoking."
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Colours come from the dark-mode switch itself (not the animated theme),
    // and the list is rebuilt whenever it flips, so no row keeps old colours.
    final dark = context.watch<ThemeController>().isDark;
    final heading = dark ? AppTheme.darkHeading : AppTheme.primaryDark;
    final muted = dark ? AppTheme.darkMuted : Colors.grey.shade700;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Species Encyclopedia (8 Classes)'),
      ),
      body: ListView.builder(
        key: ValueKey(dark),
        padding: const EdgeInsets.all(16),
        itemCount: _speciesList.length,
        itemBuilder: (_, idx) {
          final s = _speciesList[idx];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s['name']!,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: heading),
                  ),
                  Text(
                    '${s['urdu']} • ${s['scientific']}',
                    style: TextStyle(fontSize: 12, color: muted, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Habitat: ${s['habitat']}',
                    style: TextStyle(fontSize: 11, color: heading, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s['desc']!,
                    style: TextStyle(fontSize: 12, color: muted, height: 1.3),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
