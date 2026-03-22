import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/shelf_item_model.dart';
import '../widgets/news_summary_sheet.dart';

class NewsCard extends StatelessWidget {
  final ShelfItemModel item;

  const NewsCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Figma: sem fundo, thumbnail quadrada à esquerda, data + título + ••• à direita
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => NewsSummarySheet(item: item),
      ),
      child: SizedBox(
        width: 327,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Figma: thumbnail quadrada
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: item.imageUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  width: 100,
                  height: 100,
                  color: AppTheme.shimmerBase,
                ),
                errorWidget: (_, __, ___) => Container(
                  width: 100,
                  height: 100,
                  color: AppTheme.shimmerBase,
                  child: const Icon(Icons.broken_image,
                      color: Colors.white24, size: 24),
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Figma: data no topo, título abaixo, ••• no final
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Data/subtitle
                  Text(
                    item.subtitle,
                    style: TextStyle(
                      color: AppTheme.textPrimary.withValues(alpha: 0.5),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  // Título
                  Text(
                    item.title,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  // Menu •••
                  Text(
                    '•••',
                    style: TextStyle(
                      color: AppTheme.textPrimary.withValues(alpha: 0.4),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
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
