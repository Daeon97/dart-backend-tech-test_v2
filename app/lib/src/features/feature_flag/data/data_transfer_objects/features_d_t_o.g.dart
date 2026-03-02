// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'features_d_t_o.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeaturesDTO _$FeaturesDTOFromJson(Map<String, dynamic> json) => FeaturesDTO(
  notesCrud: json['notesCrud'] as bool,
  oauth: json['oauth'] as bool,
  advancedReports: json['advancedReports'] as bool,
  ssoSaml: json['ssoSaml'] as bool?,
);

Map<String, dynamic> _$FeaturesDTOToJson(FeaturesDTO instance) =>
    <String, dynamic>{
      'notesCrud': instance.notesCrud,
      'oauth': instance.oauth,
      'advancedReports': instance.advancedReports,
      'ssoSaml': instance.ssoSaml,
    };
