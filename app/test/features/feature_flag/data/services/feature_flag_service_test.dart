import 'package:test/test.dart';

import 'package:dart_backend_tech_test/src/features/feature_flag/data/data_transfer_objects/feature_flag_d_t_o.dart';
import 'package:dart_backend_tech_test/src/features/feature_flag/data/services/feature_flag_service.dart';

void main() {
  group('FeatureFlagService', () {
    late FeatureFlagService featureFlagService;

    setUp(() {
      featureFlagService = const FeatureFlagService();
    });

    group('getFeatureFlag', () {
      group('sandbox tier', () {
        test('returns sandbox tier feature flag for sandbox API key', () {
          // Arrange
          const apiKey = 'sandbox_key_123';

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          expect(result.tier, equals(Tier.sandbox));
          expect(result.features.notesCrud, isTrue);
          expect(result.features.oauth, isFalse);
          expect(result.features.advancedReports, isFalse);
          expect(result.features.ssoSaml, isNull);
        });

        test('defaults to sandbox tier for unknown key format', () {
          // Arrange
          const apiKey = 'unknown_key_format';

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          expect(result.tier, equals(Tier.sandbox));
        });
      });

      group('standard tier', () {
        test('returns standard tier feature flag for standard API key', () {
          // Arrange
          const apiKey = 'standard_key_456';

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          expect(result.tier, equals(Tier.standard));
          expect(result.features.notesCrud, isTrue);
          expect(result.features.oauth, isTrue);
          expect(result.features.advancedReports, isFalse);
          expect(result.features.ssoSaml, isNull);
        });
      });

      group('enhanced tier', () {
        test('returns enhanced tier feature flag for enhanced API key', () {
          // Arrange
          const apiKey = 'enhanced_key_789';

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          expect(result.tier, equals(Tier.enhanced));
          expect(result.features.notesCrud, isTrue);
          expect(result.features.oauth, isTrue);
          expect(result.features.advancedReports, isTrue);
          expect(result.features.ssoSaml, isNull);
        });
      });

      group('enterprise tier', () {
        test('returns enterprise tier feature flag for enterprise API key', () {
          // Arrange
          const apiKey = 'enterprise_key_000';

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          expect(result.tier, equals(Tier.enterprise));
          expect(result.features.notesCrud, isTrue);
          expect(result.features.oauth, isTrue);
          expect(result.features.advancedReports, isTrue);
          expect(result.features.ssoSaml, isTrue);
        });
      });

      group('tier detection', () {
        test('is case-sensitive when determining tier', () {
          // Arrange
          const apiKey = 'Sandbox_key_123'; // Capital S

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          expect(result.tier, equals(Tier.sandbox)); // Should default to sandbox
        });

        test('matches tier keyword anywhere in the key', () {
          // Arrange
          const apiKey = 'myprefix_enterprise_key_suffix';

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          expect(result.tier, equals(Tier.enterprise));
        });

        test('prioritizes enterprise tier over others', () {
          // Arrange
          // When multiple keywords present, most specific should win
          const apiKey = 'enterprise_with_standard_prefix';

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          // Depends on implementation - first match wins
          expect(result.tier, equals(Tier.enterprise));
        });
      });

      group('feature flag structure', () {
        test('returns valid FeatureFlagDTO', () {
          // Arrange
          const apiKey = 'test_key_123';

          // Act
          final result = featureFlagService.getFeatureFlag(apiKey);

          // Assert
          expect(result, isA<FeatureFlagDTO>());
          expect(result.tier, isA<Tier>());
          expect(result.features, isNotNull);
        });

        test('all tiers have notesCrud enabled', () {
          // Arrange
          final apiKeys = [
            'sandbox_key',
            'standard_key',
            'enhanced_key',
            'enterprise_key',
          ];

          for (final apiKey in apiKeys) {
            // Act
            final result = featureFlagService.getFeatureFlag(apiKey);

            // Assert
            expect(
              result.features.notesCrud,
              isTrue,
              reason: 'notesCrud should be enabled for $apiKey',
            );
          }
        });

        test('feature progression matches tier levels', () {
          // Arrange & Act
          final sandbox = featureFlagService.getFeatureFlag('sandbox_key');
          final standard = featureFlagService.getFeatureFlag('standard_key');
          final enhanced = featureFlagService.getFeatureFlag('enhanced_key');
          final enterprise =
              featureFlagService.getFeatureFlag('enterprise_key');

          // Assert - Each tier should have same or more features than previous
          expect(sandbox.features.notesCrud, isTrue);
          expect(standard.features.notesCrud, isTrue);
          expect(standard.features.oauth, isTrue); // New in standard
          expect(enhanced.features.advancedReports,
              isTrue); // New in enhanced
          expect(enterprise.features.ssoSaml, isTrue); // New in enterprise
        });
      });
    });
  });
}

