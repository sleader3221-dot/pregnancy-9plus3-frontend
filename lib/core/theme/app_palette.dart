import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// The app's visual palette, sampled from the app mock-ups in the Phase-1
/// deck (slide 2 "Pregnancy 9+3 Care" screens and slide 19 "Hi Priya" /
/// "How are you today?" screens). See docs/DECISIONS.md (D-UI-1).
///
/// [AppColors] keeps the slide-chrome colours extracted by
/// `tool/extract_pptx_theme.dart`; the danger red still comes from there and
/// is reserved for warning signs.
///
/// Values marked "sampled" were read from mock-up pixels; values marked
/// "accessible" are the nearest tone that keeps text at 4.5:1 (WCAG AA).
abstract final class AppPalette {
  // Brand ------------------------------------------------------------------

  /// Sampled: "Get Started" button / active tab (#E73680). Large shapes only.
  static const rose = Color(0xFFE73680);

  /// Accessible rose: white text 4.95:1, 4.59:1 on [blush].
  static const roseAccessible = Color(0xFFD81B60);

  /// Overlines, links and small rose text on any tile (≥ 5:1).
  static const roseDeep = Color(0xFFB0124F);

  /// Sampled: light end of the week hero (#FECBDF family).
  static const roseLight = Color(0xFFF9B8D0);

  /// Sampled: "Pregnancy" word-mark plum (#4D1854).
  static const plum = Color(0xFF4D1854);

  /// Headlines (deep plum-black).
  static const ink = Color(0xFF2B1633);

  /// Body text.
  static const body = Color(0xFF3F2C45);

  /// Secondary text: ≥ 5:1 on every tile.
  static const muted = Color(0xFF6E5872);

  /// Sampled: screen background (#FCF5FD → blush).
  static const blush = Color(0xFFFDF4F8);

  static const white = Color(0xFFFFFFFF);

  // Hero gradients ---------------------------------------------------------

  /// Week hero: dark end under the text keeps white text ≥ 4.5:1.
  static const heroStart = Color(0xFFB8155A);
  static const heroMid = Color(0xFFD6336F);
  static const heroEnd = Color(0xFFF27BA8);

  /// Sampled: profile header (#C84F75 → #964E72), darkened for white text.
  static const profileStart = Color(0xFFA83A63);
  static const profileEnd = Color(0xFF7A3460);

  // Tiles (sampled from the "Your Care Overview" grid) ----------------------

  static const tilePink = Color(0xFFFCE4EE);
  static const tileMint = Color(0xFFE3F4E8);
  static const tileLavender = Color(0xFFEEE8FC);
  static const tilePeach = Color(0xFFFDE8DE);
  static const tileButter = Color(0xFFFFF3D6);
  static const tileSky = Color(0xFFE3F0FB);
  static const tileTeal = Color(0xFFDFF2F1);

  // Icon accents (≥ 3:1 on their tile) --------------------------------------

  static const accentPink = roseAccessible;
  static const accentGreen = Color(0xFF2E7D4F);
  static const accentLavender = Color(0xFF5B43C4);
  static const accentCoral = Color(0xFFC2452F);
  static const accentAmber = Color(0xFF8F6009);
  static const accentTeal = AppColors.primaryAccessible;
  static const accentSky = Color(0xFF1C62AB);

  /// Sampled: "Support • not diagnosis" gold on the dark urgent card.
  static const gold = AppColors.tertiary;

  // Depth ------------------------------------------------------------------

  /// Rose-tinted soft shadow used by every card.
  static const shadow = Color(0x24B0124F);

  // Dark mode ----------------------------------------------------------------

  static const night = Color(0xFF1C1020);
  static const nightRaised = Color(0xFF2B1A31);
  static const roseOnDark = Color(0xFFFF8AB8);
  static const mutedOnDark = Color(0xFFD3BFD8);
}
