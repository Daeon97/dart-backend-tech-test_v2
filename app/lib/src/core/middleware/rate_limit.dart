import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:shelf/shelf.dart';

/// Middleware to rate limit requests using bucke approach
Middleware rateLimitMiddleware() {
  final remainingRequestsInCurrentWindow =
      int.tryParse(_rateLimitMaximumNumberOfRequestsPerWindow) ?? 60;
  final windowDurationInSeconds = int.tryParse(_rateLimitWindowInSeconds) ?? 60;

  return (handler) => (request) {
    // Allow health route without rate limiting
    if (request.url.path == 'health') return handler(request);

    final apiKey = request.context['apiKey']! as String;
    final now = DateTime.now();
    final bucket = _buckets.putIfAbsent(
      apiKey,
      () => _Bucket(remainingRequestsInCurrentWindow, now),
    );

    // Reset current window if the difference between the current time and
    // the start time of the current window is greater than the window
    // duration
    if (now.difference(bucket.windowStart).inSeconds >=
        windowDurationInSeconds) {
      bucket
        ..remaining = remainingRequestsInCurrentWindow
        ..windowStart = now;
    }

    // If there are no remaining requests in the current window, return a
    // 429 response with the remaining time in seconds
    if (bucket.remaining <= 0) {
      final retryAfter =
          windowDurationInSeconds -
          now.difference(bucket.windowStart).inSeconds;
      return _tooManyRequests(
        'Rate limit exceeded',
        retryAfter: retryAfter,
      );
    }

    bucket.remaining -= 1;
    return handler(request);
  };
}

String get _rateLimitMaximumNumberOfRequestsPerWindow =>
    Platform.environment['RATE_LIMIT_MAX'] ?? '60';

String get _rateLimitWindowInSeconds =>
    Platform.environment['RATE_LIMIT_WINDOW_SEC'] ?? '60';

/// A bucket that holds the remaining requests and the
/// start time of a rate limiting window
final class _Bucket {
  _Bucket(
    this.remaining,
    this.windowStart,
  );

  /// The number of remaining requests in the current window
  int remaining;

  /// The start time of the current window
  DateTime windowStart;
}

final _buckets = HashMap<String, _Bucket>();

Response _tooManyRequests(
  String message, {
  required int retryAfter,
}) => Response(
  429,
  body: jsonEncode({'message': message}),
  headers: {
    'Retry-After': '$retryAfter',
    ..._contentTypeApplicationJSONHeader,
  },
);

Map<String, String> get _contentTypeApplicationJSONHeader => {
  'content-type': 'application/json',
};
