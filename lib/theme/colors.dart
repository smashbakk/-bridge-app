import 'package:flutter/material.dart';

/// Brand color palette for BRIDGE.
///
/// All colors used throughout the app should be sourced from this file to
/// keep the design system consistent. Do not hardcode hex values in widgets
/// or screens.
class AppColors {
  AppColors._();

  // Brand
  static const Color teal = Color(0xFF1A4D4D);
  static const Color sand = Color(0xFFF5F0E8);
  static const Color terracotta = Color(0xFFE8A58B);

  // Teal tints/shades, used for gradients, pressed states, and surfaces.
  static const Color tealDark = Color(0xFF0F3333);
  static const Color tealLight = Color(0xFF2E6666);
  static const Color tealSurface = Color(0xFFE3EDED);

  // Terracotta tints/shades.
  static const Color terracottaDark = Color(0xFFD98466);
  static const Color terracottaLight = Color(0xFFF2C4B0);

  // Sand tints/shades.
  static const Color sandDark = Color(0xFFE8DFCE);
  static const Color sandLight = Color(0xFFFAF7F1);

  // Semantic
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFE74C3C);
  static const Color info = Color(0xFF3B82C4);

  // Neutrals (grayscale)
  static const Color neutral900 = Color(0xFF1A1A1A);
  static const Color neutral800 = Color(0xFF2D2D2D);
  static const Color neutral700 = Color(0xFF454545);
  static const Color neutral600 = Color(0xFF5E5E5E);
  static const Color neutral500 = Color(0xFF787878);
  static const Color neutral400 = Color(0xFF9E9E9E);
  static const Color neutral300 = Color(0xFFC4C4C4);
  static const Color neutral200 = Color(0xFFE0E0E0);
  static const Color neutral100 = Color(0xFFF0F0F0);
  static const Color neutral50 = Color(0xFFFAFAFA);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Text
  static const Color textPrimary = neutral900;
  static const Color textSecondary = neutral600;
  static const Color textDisabled = neutral400;
  static const Color textOnTeal = white;
  static const Color textOnSand = teal;

  /// Primary brand gradient, used on hero cards and the auth screen.
  static const LinearGradient tealGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [teal, tealDark],
  );

  static const LinearGradient warmGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [terracotta, terracottaDark],
  );
}
