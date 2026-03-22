enum ItemDomain { news, content, collection, team }

ItemDomain? itemDomainFromString(String? value) {
  if (value == null) return null;
  switch (value.toLowerCase()) {
    case 'news':
      return ItemDomain.news;
    case 'content':
      return ItemDomain.content;
    case 'collection':
      return ItemDomain.collection;
    case 'team':
      return ItemDomain.team;
    default:
      return null;
  }
}

class ShelfItemModel {
  final int id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final ItemDomain? domain;

  const ShelfItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    this.domain,
  });

  factory ShelfItemModel.fromJson(Map<String, dynamic> json) {
    return ShelfItemModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String?) ?? '',
      subtitle: (json['subtitle'] as String?) ?? '',
      imageUrl: (json['image_url'] as String?) ?? '',
      domain: itemDomainFromString(json['domain'] as String?),
    );
  }
}
