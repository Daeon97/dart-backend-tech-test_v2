import 'dart:convert';
import 'dart:io';

import 'package:shelf/shelf.dart';

/// Middleware to log requests
Middleware logRequestsCustom() =>
    (handler) => (request) async {
      final start = DateTime.now().microsecondsSinceEpoch;

      try {
        final response = await handler(request);

        final end = DateTime.now().microsecondsSinceEpoch;
        // Measure request duration in milliseconds
        final durationMilliseconds = ((end - start) / 1000).toStringAsFixed(2);

        final logMessage = jsonEncode({
          'method': request.method,
          'path': request.requestedUri.path,
          'status': response.statusCode,
          'durationInMilliseconds': durationMilliseconds,
        });

        stdout.writeln('[INFO] $logMessage');

        return response;
      } catch (e, stackTrace) {
        final logMessage = jsonEncode({
          'error': e.toString(),
          'stackTrace': stackTrace.toString(),
        });

        stdout.writeln('[ERROR] $logMessage');

        return Response.internalServerError(
          body: jsonEncode({
            'message': 'Internal Server Error, $e, $stackTrace',
          }),
          headers: {'content-type': 'application/json'},
        );
      }
    };
