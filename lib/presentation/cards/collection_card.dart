import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/shelf_item_model.dart';

class CollectionCard extends StatelessWidget {
  final ShelfItemModel item;

  const CollectionCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Figma: tall poster card, imagem preenche, título ABAIXO + •••
    return SizedBox(
      width: 253,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Área da imagem (poster)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 253,
              height: 380,
              child: CachedNetworkImage(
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
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
