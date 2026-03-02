import 'package:json_annotation/json_annotation.dart';

import 'features_d_t_o.dart';

part 'feature_flag_d_t_o.g.dart';

/// The tier the client is on, based on their API key
enum Tier {
  /// Sandbox tier
  sandbox,

  /// Standard tier
  standard,

  /// Enhanced tier
  enhanced,

  /// Enterprise tier
  enterprise,
}

/// Feature flag
@JsonSerializable()
final class FeatureFlagDTO {
  /// Feature flag
  const FeatureFlagDTO({
    required this.tier,
    required this.features,
  });

  /// Constructs a feature flag object from a JSON object
  factory FeatureFlagDTO.fromJson(Map<String, dynamic> json) =>
      _$FeatureFlagDTOFromJson(json);

  /// The tier of this flag
  final Tier tier;

  /// The features of this flag
  final FeaturesDTO features;

  /// Converts the feature flag object to a JSON object
  Map<String, dynamic> toJson() => _$FeatureFlagDTOToJson(this);
}
