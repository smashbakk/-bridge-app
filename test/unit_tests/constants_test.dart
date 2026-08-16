import 'package:bridge/constants/app_constants.dart';
import 'package:bridge/constants/sizes.dart';
import 'package:bridge/constants/spacing.dart';
import 'package:bridge/theme/colors.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppColors', () {
    test('brand colors match spec hex values', () {
      expect(AppColors.teal.toARGB32(), 0xFF1A4D4D);
      expect(AppColors.sand.toARGB32(), 0xFFF5F0E8);
      expect(AppColors.terracotta.toARGB32(), 0xFFE8A58B);
    });

    test('semantic colors match spec hex values', () {
      expect(AppColors.success.toARGB32(), 0xFF4CAF50);
      expect(AppColors.warning.toARGB32(), 0xFFFFC107);
      expect(AppColors.error.toARGB32(), 0xFFE74C3C);
    });
  });

  group('AppSpacing', () {
    test('scale is strictly increasing', () {
      const scale = [
        AppSpacing.xxs,
        AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.xxl,
        AppSpacing.xxxl,
      ];
      for (var i = 1; i < scale.length; i++) {
        expect(scale[i], greaterThan(scale[i - 1]));
      }
    });
  });

  group('AppSizes', () {
    test('radius scale is strictly increasing up to full', () {
      expect(AppSizes.radiusSm, lessThan(AppSizes.radiusMd));
      expect(AppSizes.radiusMd, lessThan(AppSizes.radiusLg));
      expect(AppSizes.radiusLg, lessThan(AppSizes.radiusXl));
      expect(AppSizes.radiusXl, lessThan(AppSizes.radiusFull));
    });
  });

  group('AppConstants', () {
    test('password minimum length matches validators expectations', () {
      expect(AppConstants.minPasswordLength, 8);
    });

    test('splash duration is 3 seconds per spec', () {
      expect(AppConstants.splashDuration, const Duration(seconds: 3));
    });
  });
}
