import 'package:json_annotation/json_annotation.dart';

part 'features_d_t_o.g.dart';

/// Features
@JsonSerializable()
final class FeaturesDTO {
  /// Features
  const FeaturesDTO({
    required this.notesCrud,
    required this.oauth,
    required this.advancedReports,
    this.ssoSaml,
  });

  /// Constructs a features object from a JSON object
  factory FeaturesDTO.fromJson(Map<String, dynamic> json) =>
      _$FeaturesDTOFromJson(json);

  /// Whether this feature supports notes CRUD
  final bool notesCrud;

  /// Whether this feature supports oath
  final bool oauth;

  /// Whether this feature supports advanced reports
  final bool advancedReports;

  /// Whether this feature supports SSO SAML
  final bool? ssoSaml;

  /// Converts the features object to a JSON object
  Map<String, dynamic> toJson() => _$FeaturesDTOToJson(this);
}