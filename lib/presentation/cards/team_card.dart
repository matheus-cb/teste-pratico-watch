import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/shelf_item_model.dart';

class TeamCard extends StatelessWidget {
  final ShelfItemModel item;

  const TeamCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Figma: círculos grandes preenchidos com cor sólida, logo centralizado
    final fillColor =
        AppTheme.teamRingColors[item.id % AppTheme.teamRingColors.length];

    return SizedBox(
      width: 160,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Figma: círculo grande preenchido (~120px diâmetro)
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: fillColor,
            ),
            child: ClipOval(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: CachedNetworkImage(
                  imageUrl: item.imageUrl,
                  fit: BoxFit.contain,
                  placeholder: (_, __) => const SizedBox.shrink(),
                  errorWidget: (_, __, ___) => const Icon(
                    Icons.sports_basketball,
                    color: Colors.white54,
                    size: 40,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Nome do time
          Text(
            item.title,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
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
    );
  }
}
