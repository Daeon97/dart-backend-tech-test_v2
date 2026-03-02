import 'package:test/test.dart';

import 'package:dart_backend_tech_test/src/core/utils/data_transfer_objects/page_d_t_o.dart';

void main() {
  group('PageDTO', () {
    group('constructor', () {
      test('creates a page DTO with all fields', () {
        // Arrange
        const page = 1;
        const limit = 10;
        const total = 100;
        final items = [1, 2, 3, 4, 5];

        // Act
        final pageDTO = PageDTO(
          page: page,
          limit: limit,
          total: total,
          items: items,
        );

        // Assert
        expect(pageDTO.page, equals(page));
        expect(pageDTO.limit, equals(limit));
        expect(pageDTO.total, equals(total));
        expect(pageDTO.items, equals(items));
      });

      test('creates a page DTO with empty items', () {
        // Arrange
        const page = 2;
        const limit = 10;
        const total = 5;
        final items = <int>[];

        // Act
        final pageDTO = PageDTO(
          page: page,
          limit: limit,
          total: total,
          items: items,
        );

        // Assert
        expect(pageDTO.page, equals(page));
        expect(pageDTO.items, isEmpty);
        expect(pageDTO.total, equals(total));
      });
    });

    group('toJson', () {
      test('converts page to JSON with items', () {
        // Arrange
        final pageDTO = PageDTO(
          page: 1,
          limit: 10,
          total: 100,
          items: ['item1', 'item2'],
        );

        // Act
        final json = pageDTO.toJson((item) => item);

        // Assert
        expect(json['page'], equals(1));
        expect(json['limit'], equals(10));
        expect(json['total'], equals(100));
        expect(json['items'], hasLength(2));
      });

      test('converts page to JSON with custom item serialization', () {
        // Arrange
        final items = [
          {'id': 1, 'name': 'Item 1'},
          {'id': 2, 'name': 'Item 2'},
        ];

        final pageDTO = PageDTO(
          page: 1,
          limit: 10,
          total: 2,
          items: items,
        );

        // Act
        final json = pageDTO.toJson((item) => item);

        // Assert
        expect(json['items'], hasLength(2));
        expect(json['items'][0]['id'], equals(1));
      });

      test('converts empty page to JSON', () {
        // Arrange
        final pageDTO = PageDTO(
          page: 1,
          limit: 10,
          total: 0,
          items: <String>[],
        );

        // Act
        final json = pageDTO.toJson((item) => item);

        // Assert
        expect(json['items'], isEmpty);
        expect(json['total'], equals(0));
      });
    });

    group('fromJson', () {
      test('creates page from JSON', () {
        // Arrange
        final json = {
          'page': 1,
          'limit': 10,
          'total': 2,
          'items': ['item1', 'item2'],
        };

        // Act
        final pageDTO = PageDTO.fromJson(json, (obj) => obj as String);

        // Assert
        expect(pageDTO.page, equals(1));
        expect(pageDTO.limit, equals(10));
        expect(pageDTO.total, equals(2));
        expect(pageDTO.items, hasLength(2));
      });

      test('creates page from JSON with custom item deserialization', () {
        // Arrange
        final json = {
          'page': 1,
          'limit': 10,
          'total': 2,
          'items': [
            {'id': 1, 'name': 'Item 1'},
            {'id': 2, 'name': 'Item 2'},
          ],
        };

        // Act
        final pageDTO = PageDTO.fromJson(
          json,
          (obj) {
            final map = obj as Map<String, dynamic>;
            return {'id': map['id'], 'name': map['name']};
          },
        );

        // Assert
        expect(pageDTO.items, hasLength(2));
      });
    });

    group('pagination calculations', () {
      test('correctly represents first page', () {
        // Arrange & Act
        final pageDTO = PageDTO(
          page: 1,
          limit: 10,
          total: 100,
          items: List.generate(10, (i) => i),
        );

        // Assert
        expect(pageDTO.page, equals(1));
        expect(pageDTO.items, hasLength(10));
      });

      test('correctly represents middle page', () {
        // Arrange & Act
        final pageDTO = PageDTO(
          page: 5,
          limit: 10,
          total: 100,
          items: List.generate(10, (i) => i + 40),
        );

        // Assert
        expect(pageDTO.page, equals(5));
        expect(pageDTO.items, hasLength(10));
      });

      test('correctly represents last page with partial items', () {
        // Arrange & Act
        final pageDTO = PageDTO(
          page: 10,
          limit: 10,
          total: 95,
          items: List.generate(5, (i) => i + 90),
        );

        // Assert
        expect(pageDTO.page, equals(10));
        expect(pageDTO.items, hasLength(5));
        expect(pageDTO.total, equals(95));
      });
    });
  });
}

