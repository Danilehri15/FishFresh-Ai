import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/app_provider.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';

class SpeciesInfo {
  final String id;
  final String name;
  final String localName;
  final String scientificName;
  final String water; // where it lives
  final String about;
  final String? photoBy; // for photos that ask for the photographer's name

  const SpeciesInfo(
    this.id,
    this.name,
    this.localName,
    this.scientificName,
    this.water,
    this.about, {
    this.photoBy,
  });
}

const speciesCatalog = [
  SpeciesInfo(
    'rohu',
    'Rohu',
    'Rahu',
    'Labeo rohita',
    'River',
    "Pakistan's favourite river fish. Firm and slightly sweet.",
  ),
  SpeciesInfo(
    'catla',
    'Thaila',
    'Catla',
    'Labeo catla',
    'River and farms',
    'Big head, large silver scales and soft, rich meat.',
    photoBy: 'iNaturalist, CC0',
  ),
  SpeciesInfo(
    'mushka',
    'Mushka',
    'Croaker',
    'Otolithes ruber',
    'Arabian Sea',
    'White, soft meat with few bones. Shops sell several croakers under this name.',
    photoBy: 'iNaturalist, CC0',
  ),
  SpeciesInfo(
    'surmai',
    'Surmai',
    'King Fish',
    'Scomberomorus commerson',
    'Arabian Sea',
    'Firm slices with almost no small bones. Great fried.',
    photoBy: 'Navaneeth Sini George, CC BY 4.0, cropped',
  ),
  SpeciesInfo(
    'palla',
    'Palla',
    'Hilsa',
    'Tenualosa ilisha',
    'Indus and sea',
    'The famous fish of Sindh. Very tasty, with many fine bones.',
    photoBy: 'Sagnik Dutta Roy, CC BY 4.0, cropped',
  ),
  SpeciesInfo(
    'trout',
    'Trout',
    'Rainbow and Brown Trout',
    'Oncorhynchus mykiss, Salmo trutta',
    'Cold northern rivers',
    'From Swat, Kaghan and Gilgit. Tender and mild.',
    photoBy: 'Jenny Saito, CC BY 4.0, cropped',
  ),
  SpeciesInfo(
    'sufaid_rohu',
    'Silver Barb',
    'Java Barb',
    'Barbonymus gonionotus',
    'River and farms',
    'A shiny river fish from South-East Asia. Lean and mild.',
  ),
  SpeciesInfo(
    'tilapia',
    'Nile Tilapia',
    'Dayya',
    'Oreochromis niloticus',
    'River and farms',
    'Mild fish, good for frying and quick curries.',
  ),
  SpeciesInfo(
    'sulemani',
    'Sulemani',
    'Milkfish',
    'Chanos chanos',
    'Coast',
    'Shiny silver scales and tender white meat.',
  ),
  SpeciesInfo(
    'pomfret',
    'Poplet',
    'Silver Pomfret',
    'Pampus argenteus',
    'Arabian Sea',
    'A premium fish: soft, buttery and easy to debone.',
  ),
  SpeciesInfo(
    'salmon',
    'Atlantic Salmon',
    'Salmon',
    'Salmo salar',
    'Imported, cold sea',
    'Rich in omega-3, with orange-pink meat.',
  ),
  SpeciesInfo(
    'anchovy',
    'European Anchovy',
    'Hamsi',
    'Engraulis encrasicolus',
    'Sea',
    'Tiny and full of flavour. Best fried crispy.',
  ),
  SpeciesInfo(
    'horsemackerel',
    'Horse Mackerel',
    'Istavrit',
    'Trachurus trachurus',
    'Sea',
    'Firm, darker meat. Great on the grill.',
  ),
];

/// Photo, a sentence and today's fair price for one species.
void showSpeciesSheet(BuildContext context, SpeciesInfo s) {
  final prices = context
      .read<AppStateProvider>()
      .marketPrices
      .where((p) => p.speciesId == s.id)
      .toList();
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: MaxWidth(
          width: 560,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: SpeciesPhoto(s.id, radius: 24),
              ),
              const SizedBox(height: 18),
              Text(
                s.name,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: ctx.headingColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                s.localName,
                style: TextStyle(fontSize: 14.5, color: ctx.mutedText),
              ),
              const SizedBox(height: 12),
              Text(
                s.about,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.45,
                  color: ctx.textColor,
                ),
              ),
              const SizedBox(height: 14),
              if (prices.isNotEmpty && prices.first.fairMax > 0)
                DetailRow(
                  'Fair price',
                  'Rs ${prices.first.fairMin} – ${prices.first.fairMax} / kg',
                ),
              DetailRow('Lives in', s.water),
              DetailRow('Scientific name', s.scientificName),
              if (s.photoBy != null) ...[
                const SizedBox(height: 10),
                Text(
                  'Photo: ${s.photoBy}',
                  style: TextStyle(fontSize: 11.5, color: ctx.mutedText),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}
