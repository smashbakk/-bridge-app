/// App-wide constants: identity, timing, and defaults.
class AppConstants {
  AppConstants._();

  static const String appName = 'BRIDGE';
  static const String appTagline = 'Your AI parenting companion';
  static const String appVersion = '1.0.0';
  static const int appBuildNumber = 1;

  // Timing
  static const Duration splashDuration = Duration(seconds: 3);
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Duration snackBarDuration = Duration(seconds: 3);
  static const Duration networkTimeout = Duration(seconds: 30);

  // Pagination / defaults
  static const int defaultPageSize = 20;
  static const int sessionHistoryPageSize = 10;

  // Validation
  static const int minPasswordLength = 8;
  static const int maxNameLength = 50;

  // Local storage keys
  static const String prefKeyOnboardingComplete = 'onboarding_complete';
  static const String prefKeyThemeMode = 'theme_mode';
  static const String prefKeyLastUserId = 'last_user_id';

  // External support resources
  static const String crisisHotline = '988';
  static const String crisisTextLine = '741741';
}
