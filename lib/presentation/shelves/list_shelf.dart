import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/shelf_item_model.dart';
import '../../data/models/shelf_model.dart';
import '../widgets/section_header.dart';

class ListShelf extends StatelessWidget {
  final ShelfModel shelf;
  final Widget Function(ShelfItemModel item) cardBuilder;

  const ListShelf({
    super.key,
    required this.shelf,
    required this.cardBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Figma: padding 24px
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.pagePadding),
          child: SectionHeader(
            title: shelf.title,
            subtitle: shelf.subtitle,
          ),
        ),
        // Figma: gap entre itens da list
        ...shelf.items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(
              left: AppTheme.pagePadding,
              right: AppTheme.pagePadding,
              bottom: 24,
            ),
            child: cardBuilder(item),
          ),
        ),
      ],
    );
  }
}
