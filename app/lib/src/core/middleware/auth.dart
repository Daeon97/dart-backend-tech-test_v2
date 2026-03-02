import 'dart:convert';
import 'dart:io';

import 'package:shelf/shelf.dart';

/// Reads X-API-Key header and validates against env API_KEYS (colon-separated)
Middleware authMiddleware() =>
    (handler) => (request) {
      // Allow health route without authentication
      if (request.url.path == 'health') return handler(request);

      stdout.writeln('Request URL path is ${request.url.path}');

      final suppliedAPIKey = request.headers['X-API-Key'];

      final availableAPIKeys = switch (environmentAPIKeys?.isNotEmpty ??
          false) {
        true => environmentAPIKeys!.split(':'),
        false => List<String>.empty(),
      }.toSet();

      if (suppliedAPIKey == null) {
        return _unauthorized('API key is missing');
      }

      if (!availableAPIKeys.contains(suppliedAPIKey)) {
        return _unauthorized('Supplied API key is invalid');
      }

      // Attach API Key to context
      final ctx = {'apiKey': suppliedAPIKey};
      return handler(request.change(context: ctx));
    };

/// The list of API Keys to allow
String? get environmentAPIKeys => Platform.environment['API_KEYS'];

Response _unauthorized(String message) => Response.unauthorized(
  jsonEncode({'message': message}),
  headers: _contentTypeApplicationJSONHeader,
);

Map<String, String> get _contentTypeApplicationJSONHeader => {
  'content-type': 'application/json',
};
