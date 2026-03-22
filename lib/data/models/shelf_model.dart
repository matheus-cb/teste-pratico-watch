import 'shelf_item_model.dart';

enum ShelfLayout { banner, carousel, list }

ShelfLayout? shelfLayoutFromString(String? value) {
  if (value == null) return null;
  switch (value.toLowerCase()) {
    case 'banner':
      return ShelfLayout.banner;
    case 'carousel':
      return ShelfLayout.carousel;
    case 'list':
      return ShelfLayout.list;
    default:
      return null;
  }
}

class ShelfModel {
  final int id;
  final int position;
  final String title;
  final String subtitle;
  final ShelfLayout? layout;
  final List<ShelfItemModel> items;

  const ShelfModel({
    required this.id,
    required this.position,
    required this.title,
    required this.subtitle,
    this.layout,
    this.items = const [],
  });

  factory ShelfModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'] as List<dynamic>?;
    final items = rawItems
            ?.map((item) =>
                ShelfItemModel.fromJson(item as Map<String, dynamic>))
            .toList() ??
        <ShelfItemModel>[];

    return ShelfModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      position: (json['position'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String?) ?? '',
      subtitle: (json['subtitle'] as String?) ?? '',
      layout: shelfLayoutFromString(json['layout'] as String?),
      items: items,
    );
  }
}
