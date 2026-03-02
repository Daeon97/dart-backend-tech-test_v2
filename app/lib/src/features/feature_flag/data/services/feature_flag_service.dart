import '../data_transfer_objects/feature_flag_d_t_o.dart';
import '../data_transfer_objects/features_d_t_o.dart';

/// API that supplies actual feature flags
final class FeatureFlagService {
  /// API that supplies actual feature flags
  const FeatureFlagService();

  /// Gets the feature flag for this API key
  FeatureFlagDTO getFeatureFlag(String apiKey) {
    final tier = _computeTierFor(apiKey);

    return switch (tier) {
      Tier.sandbox => FeatureFlagDTO(
        tier: tier,
        features: const FeaturesDTO(
          notesCrud: true,
          oauth: false,
          advancedReports: false,
        ),
      ),
      Tier.standard => FeatureFlagDTO(
        tier: tier,
        features: const FeaturesDTO(
          notesCrud: true,
          oauth: true,
          advancedReports: false,
        ),
      ),
      Tier.enhanced => FeatureFlagDTO(
        tier: tier,
        features: const FeaturesDTO(
          notesCrud: true,
          oauth: true,
          advancedReports: true,
        ),
      ),
      Tier.enterprise => FeatureFlagDTO(
        tier: tier,
        features: const FeaturesDTO(
          notesCrud: true,
          oauth: true,
          advancedReports: true,
          ssoSaml: true,
        ),
      ),
    };
  }

  Tier _computeTierFor(String apiKey) => switch (apiKey) {
    _ when apiKey.contains('enterprise') => Tier.enterprise,
    _ when apiKey.contains('enhanced') => Tier.enhanced,
    _ when apiKey.contains('standard') => Tier.standard,
    _ => Tier.sandbox,
  };
}
