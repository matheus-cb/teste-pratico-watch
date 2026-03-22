import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/shelf_model.dart';

class BannerShelf extends StatefulWidget {
  final ShelfModel shelf;

  const BannerShelf({super.key, required this.shelf});

  @override
  State<BannerShelf> createState() => _BannerShelfState();
}

class _BannerShelfState extends State<BannerShelf> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.shelf.items;

    // Figma: Banner Home 375 × 546px
    return SizedBox(
      height: 546,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: items.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              final item = items[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: item.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: AppTheme.shimmerBase,
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: AppTheme.shimmerBase,
                      child: const Icon(Icons.broken_image,
                          color: Colors.white24, size: 48),
                    ),
                  ),
                  // Gradiente escuro na metade inferior
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.3, 1.0],
                        colors: [
                          Colors.transparent,
                          Color.fromRGBO(12, 12, 12, 0.95),
                        ],
                      ),
                    ),
                  ),
                  // Figma: conteúdo sobreposto na parte inferior
                  Positioned(
                    bottom: 24,
                    left: AppTheme.pagePadding,
                    right: AppTheme.pagePadding,
                    child: Column(
                      children: [
                        // Figma: título grande, uppercase, extra bold
                        Text(
                          item.title.toUpperCase(),
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            height: 0.95,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        // Figma: botão Watch Now — largo, bg #0049C8, borderRadius 8
                        SizedBox(
                          width: double.infinity,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryBlue,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.play_arrow,
                                    color: Colors.white, size: 24),
                                SizedBox(width: 8),
                                Text(
                                  'Watch Now',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Figma: Dots loader
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            items.length,
                            (i) => AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              width: i == _currentPage ? 24 : 8,
                              height: 8,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: i == _currentPage
                                    ? AppTheme.textPrimary
                                    : AppTheme.textPrimary
                                        .withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
