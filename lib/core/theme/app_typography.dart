import 'package:material_ui/material_ui.dart';

/// Bundled fonts. The app mock-ups in the deck use a rounded geometric sans;
/// Poppins (SIL OFL, bundled) matches it and covers Latin and Devanagari.
/// Noto script fonts are fallbacks so Kannada, Devanagari and Urdu render in
/// any widget. Nothing is downloaded at runtime.
abstract final class AppTypography {
  static const family = 'Poppins';
  static const fallback = <String>[
    'NotoSans',
    'NotoSansKannada',
    'NotoSansDevanagari',
    'NotoNaskhArabic',
  ];

  /// Sizes follow the mock-up hierarchy, with body text never below 16 sp.
  static TextTheme textTheme(Color body, Color headline) {
    TextStyle s(
      double size,
      FontWeight w,
      Color c, {
      double? spacing,
      double height = 1.35,
    }) => TextStyle(
      fontFamily: family,
      fontFamilyFallback: fallback,
      fontSize: size,
      fontWeight: w,
      color: c,
      letterSpacing: spacing,
      height: height,
    );
    return TextTheme(
      displayMedium: s(40, FontWeight.w700, headline, height: 1.1),
      displaySmall: s(32, FontWeight.w700, headline, height: 1.15),
      headlineMedium: s(28, FontWeight.w700, headline, height: 1.2),
      headlineSmall: s(24, FontWeight.w700, headline, height: 1.25),
      titleLarge: s(20, FontWeight.w600, headline),
      titleMedium: s(18, FontWeight.w600, headline),
      titleSmall: s(16, FontWeight.w600, headline),
      bodyLarge: s(17, FontWeight.w400, body, height: 1.45),
      bodyMedium: s(16, FontWeight.w400, body, height: 1.45),
      bodySmall: s(16, FontWeight.w400, body, height: 1.4),
      labelLarge: s(16, FontWeight.w600, headline),
      labelMedium: s(14, FontWeight.w600, headline, spacing: 0.6),
      labelSmall: s(14, FontWeight.w500, body, spacing: 0.2),
    );
  }
}
