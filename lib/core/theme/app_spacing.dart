import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';

/// Spacing scale (4/8/12/16/24/32) and corner radii from the design system.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  /// Mock-up cards are softly rounded.
  static const double cardRadius = 24;

  /// Small tiles and chips inside cards.
  static const double tileRadius = 18;

  /// Week hero and profile header.
  static const double heroRadius = 28;
  static const double buttonRadius = 28;

  /// Height of the floating bottom navigation bar.
  static const double navHeight = 72;

  /// Minimum touch target (dp).
  static const double minTouchTarget = 48;

  /// Motion duration for normal transitions (200–300 ms band).
  static const Duration motion = Duration(milliseconds: 250);
}

/// Soft, rose-tinted depth used by cards and the navigation bar.
abstract final class AppShadows {
  static const card = [
    BoxShadow(color: AppPalette.shadow, blurRadius: 18, offset: Offset(0, 6)),
  ];

  static const raised = [
    BoxShadow(color: AppPalette.shadow, blurRadius: 28, offset: Offset(0, 10)),
  ];

  static const none = <BoxShadow>[];
}
