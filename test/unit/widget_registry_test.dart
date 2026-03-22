import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teste_pratico_watch/data/models/shelf_model.dart';
import 'package:teste_pratico_watch/presentation/cards/content_card.dart';
import 'package:teste_pratico_watch/presentation/cards/generic_card.dart';
import 'package:teste_pratico_watch/presentation/shelves/banner_shelf.dart';
import 'package:teste_pratico_watch/presentation/shelves/carousel_shelf.dart';
import 'package:teste_pratico_watch/presentation/shelves/list_shelf.dart';
import 'package:teste_pratico_watch/registry/widget_registry.dart';

ShelfModel _makeShelf(String layout, {String domain = 'News'}) {
  return ShelfModel.fromJson({
    'id': 1,
    'position': 0,
    'title': 'Test',
    'subtitle': 'Sub',
    'layout': layout,
    'items': [
      {
        'id': 1,
        'title': 'Item',
        'subtitle': 'Sub',
        'image_url': 'https://example.com/img.jpg',
        'domain': domain,
      }
    ],
  });
}

void main() {
  group('WidgetRegistry.build', () {
    testWidgets('retorna BannerShelf para layout Banner', (tester) async {
      final shelf = _makeShelf('Banner');
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: WidgetRegistry.build(shelf))),
      );

      expect(find.byType(BannerShelf), findsOneWidget);
    });

    testWidgets('retorna CarouselShelf para layout Carousel', (tester) async {
      final shelf = _makeShelf('Carousel');
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: WidgetRegistry.build(shelf))),
      );

      expect(find.byType(CarouselShelf), findsOneWidget);
    });

    testWidgets('retorna ListShelf para layout List', (tester) async {
      final shelf = _makeShelf('List');
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: WidgetRegistry.build(shelf),
            ),
          ),
        ),
      );

      expect(find.byType(ListShelf), findsOneWidget);
    });

    testWidgets('retorna SizedBox para layout desconhecido', (tester) async {
      final shelf = _makeShelf('Unknown');
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: WidgetRegistry.build(shelf))),
      );

      expect(find.byType(SizedBox), findsWidgets);
    });

    testWidgets('resolve ContentCard para domain Content', (tester) async {
      final shelf = _makeShelf('Carousel', domain: 'Content');
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: WidgetRegistry.build(shelf))),
      );

      expect(find.byType(ContentCard), findsWidgets);
    });

    testWidgets('resolve GenericCard para domain desconhecido', (tester) async {
      final shelf = _makeShelf('Carousel', domain: 'Podcast');
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: WidgetRegistry.build(shelf))),
      );

      expect(find.byType(GenericCard), findsWidgets);
    });
  });
}
