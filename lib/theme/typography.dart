import 'package:flutter/material.dart';

import 'colors.dart';

/// Typography system for BRIDGE.
///
/// Headings use Poppins SemiBold for a warm, friendly feel; body text uses
/// Inter for readability at small sizes. Both are bundled locally (see
/// pubspec.yaml > flutter > fonts) rather than fetched at runtime, so the
/// app has no font-loading network dependency.
class AppTypography {
  AppTypography._();

  static const String _heading = 'Poppins';
  static const String _body = 'Inter';

  static TextTheme get textTheme => const TextTheme(
    displayLarge: TextStyle(
      fontFamily: _heading,
      fontSize: 57,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.12,
    ),
    displayMedium: TextStyle(
      fontFamily: _heading,
      fontSize: 45,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.16,
    ),
    displaySmall: TextStyle(
      fontFamily: _heading,
      fontSize: 36,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.22,
    ),
    headlineLarge: TextStyle(
      fontFamily: _heading,
      fontSize: 32,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.25,
    ),
    headlineMedium: TextStyle(
      fontFamily: _heading,
      fontSize: 28,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.29,
    ),
    headlineSmall: TextStyle(
      fontFamily: _heading,
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.33,
    ),
    titleLarge: TextStyle(
      fontFamily: _heading,
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.27,
    ),
    titleMedium: TextStyle(
      fontFamily: _heading,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.5,
    ),
    titleSmall: TextStyle(
      fontFamily: _heading,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.43,
    ),
    bodyLarge: TextStyle(
      fontFamily: _body,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
      height: 1.5,
    ),
    bodyMedium: TextStyle(
      fontFamily: _body,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
      height: 1.43,
    ),
    bodySmall: TextStyle(
      fontFamily: _body,
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
      height: 1.33,
    ),
    labelLarge: TextStyle(
      fontFamily: _body,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.43,
    ),
    labelMedium: TextStyle(
      fontFamily: _body,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.33,
    ),
    labelSmall: TextStyle(
      fontFamily: _body,
      fontSize: 11,
      fontWeight: FontWeight.w600,
      color: AppColors.textSecondary,
      height: 1.45,
    ),
  );
}
