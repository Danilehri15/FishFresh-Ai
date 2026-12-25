import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../core/ui_kit.dart';
import 'species_info.dart';

/// The 13 species the app can recognise, as photo cards.
class CatalogView extends StatelessWidget {
  const CatalogView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fish we know')),
      body: MaxWidth(
        width: 900,
        child: GridView.builder(
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 90),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 260,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            mainAxisExtent: 208,
          ),
          itemCount: speciesCatalog.length,
          itemBuilder: (_, i) =>
              Rise(index: i, child: _SpeciesCard(speciesCatalog[i])),
        ),
      ),
    );
  }
}

/// Its own widget, so its colours follow dark mode.
class _SpeciesCard extends StatelessWidget {
  final SpeciesInfo s;
  const _SpeciesCard(this.s);

  @override
  Widget build(BuildContext context) => SoftCard(
    padding: const EdgeInsets.all(8),
    onTap: () => showSpeciesSheet(context, s),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: SpeciesPhoto(s.id, radius: 16),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 10, 6, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: context.headingColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                s.localName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12.5, color: context.mutedText),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
