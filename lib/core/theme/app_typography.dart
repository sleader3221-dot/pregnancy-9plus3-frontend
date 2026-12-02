import 'package:material_ui/material_ui.dart';

/// Bundled fonts. The deck uses Aptos, which may not be redistributed, so
/// Noto Sans is used (see docs/DECISIONS.md). Script fonts are fallbacks so
/// Kannada, Devanagari and Urdu render in any widget.
abstract final class AppTypography {
  static const family = 'NotoSans';
  static const fallback = <String>[
    'NotoSansKannada',
    'NotoSansDevanagari',
    'NotoNaskhArabic',
  ];

  /// Sizes follow the deck hierarchy, with body text never below 16 sp.
  static TextTheme textTheme(Color body, Color headline) {
    TextStyle s(double size, FontWeight w, Color c, {double? spacing}) =>
        TextStyle(
          fontFamily: family,
          fontFamilyFallback: fallback,
          fontSize: size,
          fontWeight: w,
          color: c,
          letterSpacing: spacing,
          height: 1.35,
        );
    return TextTheme(
      displaySmall: s(32, FontWeight.w700, headline),
      headlineMedium: s(28, FontWeight.w700, headline),
      headlineSmall: s(24, FontWeight.w700, headline),
      titleLarge: s(22, FontWeight.w700, headline),
      titleMedium: s(18, FontWeight.w600, headline),
      titleSmall: s(16, FontWeight.w600, headline),
      bodyLarge: s(18, FontWeight.w400, body),
      bodyMedium: s(16, FontWeight.w400, body),
      bodySmall: s(16, FontWeight.w400, body),
      labelLarge: s(16, FontWeight.w600, headline),
      labelMedium: s(14, FontWeight.w700, headline, spacing: 0.8),
      labelSmall: s(14, FontWeight.w600, body, spacing: 0.4),
    );
  }
}
