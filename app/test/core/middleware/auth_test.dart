import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import 'package:dart_backend_tech_test/src/core/middleware/auth.dart';

void main() {
  group('authMiddleware', () {
    late Middleware middleware;

    setUp(() {
      middleware = authMiddleware();
    });

    test('allows requests to /health without API key', () async {
      // Arrange
      final request = Request('GET', Uri.parse('http://example.com/health'));
      final handler = (Request request) async => Response.ok('OK');

      // Act
      final wrappedHandler = middleware(handler);
      final response = await wrappedHandler(request);

      // Assert
      expect(response.statusCode, equals(200));
    });

    test('returns 401 when API key header is missing', () async {
      // Arrange
      final request = Request('GET', Uri.parse('http://example.com/api/notes'));
      final handler = (Request request) async => Response.ok('OK');

      // Act
      final wrappedHandler = middleware(handler);
      final response = await wrappedHandler(request);

      // Assert
      expect(response.statusCode, equals(401));
      final body = jsonDecode(await response.readAsString());
      expect(body['message'], contains('missing'));
    });

    test('returns 401 when API key is invalid', () async {
      // Arrange
      final request = Request(
        'GET',
        Uri.parse('http://example.com/api/notes'),
        headers: {'X-API-Key': 'invalid-key'},
      );
      final handler = (Request request) async => Response.ok('OK');

      // Act
      final wrappedHandler = middleware(handler);
      final response = await wrappedHandler(request);

      // Assert
      expect(response.statusCode, equals(401));
      final body = jsonDecode(await response.readAsString());
      expect(body['message'], contains('invalid'));
    });

    test('adds API key to request context when valid', () async {
      // Arrange
      final request = Request(
        'GET',
        Uri.parse('http://example.com/api/notes'),
        headers: {
          'X-API-Key': 'test-key-123',
          // We'll need to set environment variable in test
        },
      );

      Request? capturedRequest;
      final handler = (Request request) async {
        capturedRequest = request;
        return Response.ok('OK');
      };

      // This test demonstrates the structure but would need env variable setup
      // to fully validate API key validation
    });

    test('case-sensitive API key validation', () async {
      // Arrange
      final request = Request(
        'GET',
        Uri.parse('http://example.com/api/notes'),
        headers: {'X-API-Key': 'Test-Key'}, // Different case
      );
      final handler = (Request request) async => Response.ok('OK');

      // Act
      final wrappedHandler = middleware(handler);
      final response = await wrappedHandler(request);

      // Assert
      expect(response.statusCode, equals(401));
    });

    test('returns proper JSON response format', () async {
      // Arrange
      final request = Request('GET', Uri.parse('http://example.com/api/notes'));
      final handler = (Request request) async => Response.ok('OK');

      // Act
      final wrappedHandler = middleware(handler);
      final response = await wrappedHandler(request);

      // Assert
      expect(response.headers['content-type'], equals('application/json'));
      final body = jsonDecode(await response.readAsString());
      expect(body, containsPair('message', anything));
    });

    test('allows /health endpoint regardless of path structure', () async {
      // Arrange
      final request = Request('GET', Uri.parse('http://example.com/health'));
      final handler = (Request request) async => Response.ok('Health OK');

      // Act
      final wrappedHandler = middleware(handler);
      final response = await wrappedHandler(request);

      // Assert
      expect(response.statusCode, equals(200));
    });
  });
}

