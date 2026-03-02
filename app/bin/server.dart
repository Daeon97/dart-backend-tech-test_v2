import 'dart:io';

import 'package:dart_backend_tech_test/src/core/middleware/auth.dart';
import 'package:dart_backend_tech_test/src/core/middleware/logging.dart';
import 'package:dart_backend_tech_test/src/core/middleware/rate_limit.dart';
import 'package:dart_backend_tech_test/src/core/routing/app_router.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;

void main(List<String> args) async {
  final port = int.tryParse(Platform.environment['PORT'] ?? '8080') ?? 8080;

  // // Healthcheck
  // appRouter.get('/health', (Request req) async {
  //   return Response.ok('ok', headers: {'content-type': 'text/plain'});
  // });
  //
  // // Feature flags
  // appRouter.get('/v1/feature-flags', FeatureFlagsService.handleGet);

  // Pipeline
  final handler = const Pipeline()
      .addMiddleware(logRequestsCustom())
      .addMiddleware(authMiddleware())
      .addMiddleware(rateLimitMiddleware())
      .addHandler(appRouter.call);

  final server = await io.serve(handler, InternetAddress.anyIPv4, port);
  print('🚀 Server listening on port ${server.port}');
}
