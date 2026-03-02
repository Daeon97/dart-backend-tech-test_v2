// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_flag_d_t_o.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeatureFlagDTO _$FeatureFlagDTOFromJson(Map<String, dynamic> json) =>
    FeatureFlagDTO(
      tier: $enumDecode(_$TierEnumMap, json['tier']),
      features: FeaturesDTO.fromJson(json['features'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FeatureFlagDTOToJson(FeatureFlagDTO instance) =>
    <String, dynamic>{
      'tier': _$TierEnumMap[instance.tier]!,
      'features': instance.features,
    };

const _$TierEnumMap = {
  Tier.sandbox: 'sandbox',
  Tier.standard: 'standard',
  Tier.enhanced: 'enhanced',
  Tier.enterprise: 'enterprise',
};
