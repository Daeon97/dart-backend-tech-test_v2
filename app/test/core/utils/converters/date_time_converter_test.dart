import 'package:test/test.dart';

import 'package:dart_backend_tech_test/src/core/utils/converters/date_time_converter.dart';

void main() {
  group('StringDateTimeConverter', () {
    late StringDateTimeConverter converter;

    setUp(() {
      converter = const StringDateTimeConverter();
    });

    group('toJson', () {
      test('converts DateTime to ISO8601 string', () {
        // Arrange
        final dateTime = DateTime(2024, 1, 15, 10, 30, 45);

        // Act
        final result = converter.toJson(dateTime);

        // Assert
        expect(result, equals('2024-01-15T10:30:45.000'));
      });

      test('converts DateTime with milliseconds to ISO8601 string', () {
        // Arrange
        final dateTime = DateTime(2024, 1, 15, 10, 30, 45, 123);

        // Act
        final result = converter.toJson(dateTime);

        // Assert
        expect(result, contains('2024-01-15T10:30:45.123'));
      });

      test('converts UTC DateTime correctly', () {
        // Arrange
        final dateTime = DateTime.utc(2024, 1, 15, 10, 30, 45);

        // Act
        final result = converter.toJson(dateTime);

        // Assert
        expect(result, contains('2024-01-15T10:30:45'));
      });
    });

    group('fromJson', () {
      test('parses ISO8601 string to DateTime', () {
        // Arrange
        const dateTimeString = '2024-01-15T10:30:45.000';

        // Act
        final result = converter.fromJson(dateTimeString);

        // Assert
        expect(result, isA<DateTime>());
        expect(result.year, equals(2024));
        expect(result.month, equals(1));
        expect(result.day, equals(15));
        expect(result.hour, equals(10));
        expect(result.minute, equals(30));
        expect(result.second, equals(45));
      });

      test('parses ISO8601 string with milliseconds', () {
        // Arrange
        const dateTimeString = '2024-01-15T10:30:45.123';

        // Act
        final result = converter.fromJson(dateTimeString);

        // Assert
        expect(result.millisecond, equals(123));
      });

      test('parses ISO8601 string with Z timezone', () {
        // Arrange
        const dateTimeString = '2024-01-15T10:30:45.000Z';

        // Act
        final result = converter.fromJson(dateTimeString);

        // Assert
        expect(result, isA<DateTime>());
        expect(result.year, equals(2024));
      });

      test('parses ISO8601 string with offset timezone', () {
        // Arrange
        const dateTimeString = '2024-01-15T10:30:45+01:00';

        // Act
        final result = converter.fromJson(dateTimeString);

        // Assert
        expect(result, isA<DateTime>());
      });
    });

    group('round-trip conversion', () {
      test('converts DateTime to string and back preserves date/time', () {
        // Arrange
        final originalDateTime = DateTime(2024, 1, 15, 10, 30, 45);

        // Act
        final jsonString = converter.toJson(originalDateTime);
        final resultDateTime = converter.fromJson(jsonString);

        // Assert
        expect(resultDateTime.year, equals(originalDateTime.year));
        expect(resultDateTime.month, equals(originalDateTime.month));
        expect(resultDateTime.day, equals(originalDateTime.day));
        expect(resultDateTime.hour, equals(originalDateTime.hour));
        expect(resultDateTime.minute, equals(originalDateTime.minute));
        expect(resultDateTime.second, equals(originalDateTime.second));
      });

      test('handles current time round-trip', () {
        // Arrange
        final now = DateTime.now();

        // Act
        final jsonString = converter.toJson(now);
        final result = converter.fromJson(jsonString);

        // Assert
        expect(result.year, equals(now.year));
        expect(result.month, equals(now.month));
        expect(result.day, equals(now.day));
        expect(result.hour, equals(now.hour));
        expect(result.minute, equals(now.minute));
        expect(result.second, equals(now.second));
      });
    });
  });
}

