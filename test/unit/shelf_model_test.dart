import 'package:flutter_test/flutter_test.dart';
import 'package:teste_pratico_watch/data/models/shelf_model.dart';
import 'package:teste_pratico_watch/data/models/shelf_item_model.dart';

void main() {
  group('ShelfModel.fromJson', () {
    test('parseia shelf válida com layout Banner', () {
      final json = {
        'id': 1,
        'position': 0,
        'title': 'Top Stories',
        'subtitle': 'As mais lidas',
        'layout': 'Banner',
        'items': [
          {
            'id': 10,
            'title': 'Notícia 1',
            'subtitle': 'Subtítulo',
            'image_url': 'https://example.com/img.jpg',
            'domain': 'News',
          }
        ],
      };

      final shelf = ShelfModel.fromJson(json);

      expect(shelf.id, 1);
      expect(shelf.position, 0);
      expect(shelf.title, 'Top Stories');
      expect(shelf.subtitle, 'As mais lidas');
      expect(shelf.layout, ShelfLayout.banner);
      expect(shelf.items.length, 1);
      expect(shelf.items.first.domain, ItemDomain.news);
    });

    test('retorna layout null para valor desconhecido', () {
      final json = {
        'id': 2,
        'position': 1,
        'title': 'Test',
        'subtitle': 'Sub',
        'layout': 'Unknown',
        'items': [],
      };

      final shelf = ShelfModel.fromJson(json);

      expect(shelf.layout, isNull);
    });

    test('retorna domain null para valor desconhecido', () {
      final json = {
        'id': 3,
        'position': 0,
        'title': 'Test',
        'subtitle': 'Sub',
        'layout': 'Carousel',
        'items': [
          {
            'id': 1,
            'title': 'Item',
            'subtitle': 'Sub',
            'image_url': 'https://example.com/img.jpg',
            'domain': 'Podcast',
          }
        ],
      };

      final shelf = ShelfModel.fromJson(json);

      expect(shelf.items.first.domain, isNull);
    });

    // A ordenação por position é responsabilidade do ShelvesService,
    // não do model. Esse comportamento deve ser testado em
    // shelves_service_test.dart.

    test('retorna lista vazia de items se campo ausente', () {
      final json = {
        'id': 4,
        'position': 0,
        'title': 'Test',
        'subtitle': 'Sub',
        'layout': 'List',
      };

      final shelf = ShelfModel.fromJson(json);

      expect(shelf.items.isEmpty, isTrue);
    });

    test('usa string vazia como fallback para campos string nulos', () {
      final json = {
        'id': 5,
        'position': 0,
        'title': null,
        'subtitle': null,
        'layout': 'Banner',
        'items': [],
      };

      final shelf = ShelfModel.fromJson(json);

      expect(shelf.title, '');
      expect(shelf.subtitle, '');
    });
  });

  group('shelfLayoutFromString', () {
    test('mapeia Banner corretamente', () {
      expect(shelfLayoutFromString('Banner'), ShelfLayout.banner);
    });

    test('mapeia Carousel corretamente', () {
      expect(shelfLayoutFromString('Carousel'), ShelfLayout.carousel);
    });

    test('mapeia List corretamente', () {
      expect(shelfLayoutFromString('List'), ShelfLayout.list);
    });

    test('retorna null para valor desconhecido', () {
      expect(shelfLayoutFromString('Grid'), isNull);
    });

    test('retorna null para null', () {
      expect(shelfLayoutFromString(null), isNull);
    });
  });
}
