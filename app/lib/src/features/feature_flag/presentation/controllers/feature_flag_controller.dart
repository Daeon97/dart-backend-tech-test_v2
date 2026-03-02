import 'dart:convert';

import 'package:shelf/shelf.dart';

import '../../data/services/feature_flag_service.dart';

/// Intermediate API that performs feature flag related
/// operations on behalf of the client
final class FeatureFlagController {
  /// Intermediate API that performs feature flag related
  /// operations on behalf of the client
  const FeatureFlagController(
    FeatureFlagService featureFlagService,
  ) : _featureFlagService = featureFlagService;

  final FeatureFlagService _featureFlagService;

  /// Gets the feature flag for the client based on
  /// the requesting client's API key
  Future<Response> getFeatureFlag(Request request) async {
    final apiKey = request.context['apiKey']! as String;

    final featureFlag = _featureFlagService.getFeatureFlag(apiKey);

    return _ok(featureFlag.toJson());
  }

  Response _ok(Map<String, dynamic> json) => Response.ok(
    jsonEncode(json),
    headers: _contentTypeApplicationJSONHeader,
  );

  Map<String, String> get _contentTypeApplicationJSONHeader => {
    'content-type': 'application/json',
  };
}
