/// Spacing scale (4/8/12/16/24/32) and corner radii from the design system.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  static const double cardRadius = 16;
  static const double buttonRadius = 28;

  /// Minimum touch target (dp).
  static const double minTouchTarget = 48;

  /// Motion duration for normal transitions (200–300 ms band).
  static const Duration motion = Duration(milliseconds: 250);
}
