import 'package:flutter/material.dart';

import '../data/models/shelf_item_model.dart';
import '../data/models/shelf_model.dart';
import '../presentation/cards/collection_card.dart';
import '../presentation/cards/content_card.dart';
import '../presentation/cards/generic_card.dart';
import '../presentation/cards/news_card.dart';
import '../presentation/cards/team_card.dart';
import '../presentation/shelves/banner_shelf.dart';
import '../presentation/shelves/carousel_shelf.dart';
import '../presentation/shelves/list_shelf.dart';

abstract class WidgetRegistry {
  static Widget build(ShelfModel shelf) {
    switch (shelf.layout) {
      case ShelfLayout.banner:
        return _buildBanner(shelf);
      case ShelfLayout.carousel:
        return _buildCarousel(shelf);
      case ShelfLayout.list:
        return _buildList(shelf);
      case null:
        return const SizedBox.shrink();
    }
  }

  static Widget _buildBanner(ShelfModel shelf) {
    return BannerShelf(shelf: shelf);
  }

  static Widget _buildCarousel(ShelfModel shelf) {
    return CarouselShelf(
      shelf: shelf,
      cardBuilder: (item) => _buildCard(item),
    );
  }

  static Widget _buildList(ShelfModel shelf) {
    return ListShelf(
      shelf: shelf,
      cardBuilder: (item) => _buildCard(item),
    );
  }

  static Widget _buildCard(ShelfItemModel item) {
    switch (item.domain) {
      case ItemDomain.content:
        return ContentCard(item: item);
      case ItemDomain.team:
        return TeamCard(item: item);
      case ItemDomain.news:
        return NewsCard(item: item);
      case ItemDomain.collection:
        return CollectionCard(item: item);
      case null:
        return GenericCard(item: item);
    }
  }
}
