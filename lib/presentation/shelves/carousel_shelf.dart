import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/shelf_item_model.dart';
import '../../data/models/shelf_model.dart';
import '../widgets/section_header.dart';

class CarouselShelf extends StatelessWidget {
  final ShelfModel shelf;
  final Widget Function(ShelfItemModel item) cardBuilder;

  const CarouselShelf({
    super.key,
    required this.shelf,
    required this.cardBuilder,
  });

  /// Alturas por tipo de card (imagem + texto abaixo)
  double _resolveHeight() {
    if (shelf.items.isEmpty) return 260;
    final domain = shelf.items.first.domain;
    return switch (domain) {
      ItemDomain.collection => 440, // 380 imagem + 10 gap + título + •••
      ItemDomain.content => 260,    // 190 imagem + 10 gap + título + subtitle
      ItemDomain.team => 195,       // 120 círculo + 10 gap + nome + •••
      ItemDomain.news => 110,       // 100 thumbnail + margens
      _ => 260,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Figma: padding lateral 24px
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.pagePadding),
          child: SectionHeader(
            title: shelf.title,
            subtitle: shelf.subtitle,
          ),
        ),
        SizedBox(
          height: _resolveHeight(),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            // Figma: padding left 24px
            padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.pagePadding),
            itemCount: shelf.items.length,
            itemBuilder: (_, index) => Padding(
              // Figma: gap 16px entre cards
              padding: const EdgeInsets.only(right: AppTheme.cardGap),
              child: cardBuilder(shelf.items[index]),
            ),
          ),
        ),
      ],
    );
  }
}
