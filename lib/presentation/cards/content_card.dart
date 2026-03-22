import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/shelf_item_model.dart';

class ContentCard extends StatelessWidget {
  final ShelfItemModel item;

  const ContentCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final isLive = item.subtitle.toLowerCase().contains('live') ||
        item.subtitle.toLowerCase().contains('ao vivo');

    // Figma: imagem no topo com rounded corners, título/subtitle ABAIXO, menu •••
    return SizedBox(
      width: 320,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Área da imagem
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 190,
              width: 320,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: item.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (_, __) =>
                        Container(color: AppTheme.shimmerBase),
                    errorWidget: (_, __, ___) => Container(
                      color: AppTheme.shimmerBase,
                      child: const Icon(Icons.broken_image,
                          color: Colors.white24, size: 32),
                    ),
                  ),
                  // Badge LIVE NOW
                  if (isLive)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppTheme.liveBadgeBg,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'LIVE NOW',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Título + menu •••
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  '•••',
                  style: TextStyle(
                    color: AppTheme.textPrimary.withValues(alpha: 0.5),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          // Subtitle
          Text(
            item.subtitle,
            style: TextStyle(
              color: AppTheme.textPrimary.withValues(alpha: 0.5),
              fontSize: 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
