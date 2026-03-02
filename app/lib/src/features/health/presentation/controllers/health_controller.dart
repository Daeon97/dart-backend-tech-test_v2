import 'dart:convert';

import 'package:shelf/shelf.dart';

/// Intermediate API that performs health related
/// operations on behalf of the client
final class HealthController {
  /// Intermediate API that performs health related
  /// operations on behalf of the client
  const HealthController();

  /// Gets the health on behalf of the client
  Future<Response> getHealth(Request request) async => _ok('ok');

  Response _ok(String message) => Response.ok(
    jsonEncode({'status': message}),
    headers: _contentTypeApplicationJSONHeader,
  );

  Map<String, String> get _contentTypeApplicationJSONHeader => {
    'content-type': 'application/json',
  };
}
