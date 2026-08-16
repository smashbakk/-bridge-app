/// Spacing scale used for padding, margins, and gaps throughout the app.
///
/// Based on a 4px grid so layouts stay visually consistent.
class AppSpacing {
  AppSpacing._();

  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 64;

  /// Standard horizontal page padding.
  static const double screenPadding = md;

  /// Standard gap between stacked cards/sections.
  static const double sectionGap = lg;
}
