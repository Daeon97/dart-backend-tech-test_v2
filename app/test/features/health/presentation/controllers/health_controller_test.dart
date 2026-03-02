import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import 'package:dart_backend_tech_test/src/features/health/presentation/controllers/health_controller.dart';

void main() {
  group('HealthController', () {
    late HealthController healthController;

    setUp(() {
      healthController = const HealthController();
    });

    group('getHealth', () {
      test('returns 200 OK status', () async {
        // Arrange
        final request = Request('GET', Uri.parse('http://example.com/health'));

        // Act
        final response = await healthController.getHealth(request);

        // Assert
        expect(response.statusCode, equals(200));
      });

      test('returns correct JSON response format', () async {
        // Arrange
        final request = Request('GET', Uri.parse('http://example.com/health'));

        // Act
        final response = await healthController.getHealth(request);
        final body = jsonDecode(await response.readAsString());

        // Assert
        expect(body['status'], equals('ok'));
      });

      test('returns application/json content type', () async {
        // Arrange
        final request = Request('GET', Uri.parse('http://example.com/health'));

        // Act
        final response = await healthController.getHealth(request);

        // Assert
        expect(response.headers['content-type'], equals('application/json'));
      });

      test('responds successfully with any HTTP method', () async {
        // Arrange
        final methods = ['GET', 'POST', 'PUT', 'DELETE', 'PATCH'];

        for (final method in methods) {
          // Act
          final request =
              Request(method, Uri.parse('http://example.com/health'));
          final response = await healthController.getHealth(request);

          // Assert
          expect(response.statusCode, equals(200));
        }
      });

      test('returns valid JSON structure', () async {
        // Arrange
        final request = Request('GET', Uri.parse('http://example.com/health'));

        // Act
        final response = await healthController.getHealth(request);
        final body = jsonDecode(await response.readAsString());

        // Assert
        expect(body, isA<Map>());
        expect(body.containsKey('status'), isTrue);
        expect(body['status'], isA<String>());
      });
    });
  });
}

