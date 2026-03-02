import 'package:test/test.dart';

import 'package:dart_backend_tech_test/src/features/note/data/data_transfer_objects/note_d_t_o.dart';

void main() {
  group('NoteDTO', () {
    group('constructor', () {
      test('creates a note DTO with all fields', () {
        // Arrange
        const id = 'note-123';
        const title = 'Test Note';
        const content = 'Test Content';
        final createdAt = DateTime(2024, 1, 1);
        final updatedAt = DateTime(2024, 1, 2);

        // Act
        final noteDTO = NoteDTO(
          id: id,
          title: title,
          content: content,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

        // Assert
        expect(noteDTO.id, equals(id));
        expect(noteDTO.title, equals(title));
        expect(noteDTO.content, equals(content));
        expect(noteDTO.createdAt, equals(createdAt));
        expect(noteDTO.updatedAt, equals(updatedAt));
      });

      test('creates a note DTO with optional fields as null', () {
        // Arrange
        const id = 'note-456';
        const title = 'Test Note';

        // Act
        final noteDTO = NoteDTO(
          id: id,
          title: title,
        );

        // Assert
        expect(noteDTO.id, equals(id));
        expect(noteDTO.title, equals(title));
        expect(noteDTO.content, isNull);
        expect(noteDTO.createdAt, isNull);
        expect(noteDTO.updatedAt, isNull);
      });
    });

    group('toJson', () {
      test('converts note to JSON with all fields', () {
        // Arrange
        const id = 'note-123';
        const title = 'Test Note';
        const content = 'Test Content';
        final createdAt = DateTime(2024, 1, 1);
        final updatedAt = DateTime(2024, 1, 2);

        final noteDTO = NoteDTO(
          id: id,
          title: title,
          content: content,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

        // Act
        final json = noteDTO.toJson();

        // Assert
        expect(json['id'], equals(id));
        expect(json['title'], equals(title));
        expect(json['content'], equals(content));
        expect(json.containsKey('createdAt'), isTrue);
        expect(json.containsKey('updatedAt'), isTrue);
      });

      test('converts note to JSON with null optional fields', () {
        // Arrange
        const id = 'note-456';
        const title = 'Test Note';

        final noteDTO = NoteDTO(
          id: id,
          title: title,
        );

        // Act
        final json = noteDTO.toJson();

        // Assert
        expect(json['id'], equals(id));
        expect(json['title'], equals(title));
        expect(json['content'], isNull);
        expect(json['createdAt'], isNull);
        expect(json['updatedAt'], isNull);
      });
    });

    group('fromJson', () {
      test('creates note from JSON with all fields', () {
        // Arrange
        final json = {
          'id': 'note-123',
          'title': 'Test Note',
          'content': 'Test Content',
          'createdAt': '2024-01-01T00:00:00.000Z',
          'updatedAt': '2024-01-02T00:00:00.000Z',
        };

        // Act
        final noteDTO = NoteDTO.fromJson(json);

        // Assert
        expect(noteDTO.id, equals('note-123'));
        expect(noteDTO.title, equals('Test Note'));
        expect(noteDTO.content, equals('Test Content'));
      });

      test('creates note from JSON with null optional fields', () {
        // Arrange
        final json = {
          'id': 'note-456',
          'title': 'Test Note',
          'content': null,
          'createdAt': null,
          'updatedAt': null,
        };

        // Act
        final noteDTO = NoteDTO.fromJson(json);

        // Assert
        expect(noteDTO.id, equals('note-456'));
        expect(noteDTO.title, equals('Test Note'));
        expect(noteDTO.content, isNull);
        expect(noteDTO.createdAt, isNull);
        expect(noteDTO.updatedAt, isNull);
      });
    });

    group('equality', () {
      test('two note DTOs with different data are not equal by reference', () {
        // Arrange
        final noteDTO1 = NoteDTO(id: 'note-123', title: 'Test Note 1');
        final noteDTO2 = NoteDTO(id: 'note-456', title: 'Test Note 2');

        // Assert
        expect(noteDTO1, isNot(noteDTO2));
      });
    });
  });
}

