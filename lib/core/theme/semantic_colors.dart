import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_palette.dart';

/// One pastel tile with the accent used for icons and overlines on it.
@immutable
class TileColors {
  const TileColors(this.background, this.accent);

  final Color background;
  final Color accent;
}

/// Colours with a fixed meaning that Material's [ColorScheme] does not cover.
@immutable
class SemanticColors extends ThemeExtension<SemanticColors> {
  const SemanticColors({
    required this.danger,
    required this.onDanger,
    required this.dangerContainer,
    required this.onDangerContainer,
    required this.caution,
    required this.onCaution,
    required this.success,
    required this.ink,
    required this.muted,
    required this.heart,
    required this.stagePregnancy,
    required this.stageBirth,
    required this.stageInfant,
    required this.stageToddler,
    required this.onStage,
    required this.overlineOnStage,
    required this.cardSurface,
    required this.brand,
    required this.brandOnTint,
    required this.plum,
    required this.gold,
    required this.urgentSurface,
    required this.heroGradient,
    required this.profileGradient,
    required this.onHero,
    required this.shadow,
    required this.pink,
    required this.mint,
    required this.lavender,
    required this.peach,
    required this.butter,
    required this.sky,
    required this.teal,
  });

  /// Warning signs ONLY.
  final Color danger;
  final Color onDanger;
  final Color dangerContainer;
  final Color onDangerContainer;

  /// Overdue reminders, always with an icon and a word.
  final Color caution;
  final Color onCaution;

  /// Given / done states (paired with an icon and a word).
  final Color success;
  final Color ink;
  final Color muted;

  /// Decorative accent for the greeting heart and journey arrows.
  final Color heart;

  final Color stagePregnancy;
  final Color stageBirth;
  final Color stageInfant;
  final Color stageToddler;

  /// Text colour on any stage tint.
  final Color onStage;

  /// Rose overline on any stage tint (accessible tone).
  final Color overlineOnStage;
  final Color cardSurface;

  /// Mock-up rose for buttons, the active tab and progress.
  final Color brand;

  /// Rose for small text on pastel tiles.
  final Color brandOnTint;

  /// Word-mark plum.
  final Color plum;

  /// "Support • not diagnosis" gold on the dark urgent card.
  final Color gold;

  /// Dark card behind "Do not wait for the app" (deck slide 12).
  final Color urgentSurface;

  final List<Color> heroGradient;
  final List<Color> profileGradient;

  /// Text and icons on the hero gradients.
  final Color onHero;

  final Color shadow;

  /// Pastel tiles from the "Your Care Overview" grid.
  final TileColors pink;
  final TileColors mint;
  final TileColors lavender;
  final TileColors peach;
  final TileColors butter;
  final TileColors sky;
  final TileColors teal;

  static const light = SemanticColors(
    danger: AppColors.danger,
    onDanger: AppPalette.white,
    dangerContainer: AppColors.dangerContainer,
    onDangerContainer: AppPalette.ink,
    caution: AppColors.caution,
    onCaution: AppPalette.ink,
    success: AppPalette.accentGreen,
    ink: AppPalette.ink,
    muted: AppPalette.muted,
    heart: AppPalette.rose,
    stagePregnancy: AppPalette.tilePink,
    stageBirth: AppPalette.tileLavender,
    stageInfant: AppPalette.tilePeach,
    stageToddler: AppPalette.tileSky,
    onStage: AppPalette.ink,
    overlineOnStage: AppPalette.roseDeep,
    cardSurface: AppPalette.white,
    brand: AppPalette.roseAccessible,
    brandOnTint: AppPalette.roseDeep,
    plum: AppPalette.plum,
    gold: AppPalette.gold,
    urgentSurface: AppPalette.ink,
    heroGradient: [
      AppPalette.heroStart,
      AppPalette.heroMid,
      AppPalette.heroEnd,
    ],
    profileGradient: [AppPalette.profileStart, AppPalette.profileEnd],
    onHero: AppPalette.white,
    shadow: AppPalette.shadow,
    pink: _tilesPink,
    mint: _tilesMint,
    lavender: _tilesLavender,
    peach: _tilesPeach,
    butter: _tilesButter,
    sky: _tilesSky,
    teal: _tilesTeal,
  );

  /// Dark mode: plum-night surfaces; pastel tiles keep ink text. The danger
  /// red is lightened so it stays distinguishable at 4.5:1.
  static const dark = SemanticColors(
    danger: AppColors.dangerOnDark,
    onDanger: AppPalette.ink,
    dangerContainer: AppColors.dangerContainerDark,
    onDangerContainer: AppPalette.white,
    caution: AppColors.caution,
    onCaution: AppPalette.ink,
    success: AppColors.primaryOnDark,
    ink: AppPalette.white,
    muted: AppPalette.mutedOnDark,
    heart: AppPalette.roseOnDark,
    stagePregnancy: AppPalette.tilePink,
    stageBirth: AppPalette.tileLavender,
    stageInfant: AppPalette.tilePeach,
    stageToddler: AppPalette.tileSky,
    onStage: AppPalette.ink,
    overlineOnStage: AppPalette.roseDeep,
    cardSurface: AppPalette.nightRaised,
    brand: AppPalette.roseAccessible,
    brandOnTint: AppPalette.roseDeep,
    plum: AppPalette.roseOnDark,
    gold: AppPalette.gold,
    urgentSurface: Color(0xFF0E0711),
    heroGradient: [
      AppPalette.heroStart,
      AppPalette.heroMid,
      AppPalette.heroEnd,
    ],
    profileGradient: [AppPalette.profileStart, AppPalette.profileEnd],
    onHero: AppPalette.white,
    shadow: Color(0x40000000),
    pink: _tilesPink,
    mint: _tilesMint,
    lavender: _tilesLavender,
    peach: _tilesPeach,
    butter: _tilesButter,
    sky: _tilesSky,
    teal: _tilesTeal,
  );

  static const _tilesPink = TileColors(
    AppPalette.tilePink,
    AppPalette.accentPink,
  );
  static const _tilesMint = TileColors(
    AppPalette.tileMint,
    AppPalette.accentGreen,
  );
  static const _tilesLavender = TileColors(
    AppPalette.tileLavender,
    AppPalette.accentLavender,
  );
  static const _tilesPeach = TileColors(
    AppPalette.tilePeach,
    AppPalette.accentCoral,
  );
  static const _tilesButter = TileColors(
    AppPalette.tileButter,
    AppPalette.accentAmber,
  );
  static const _tilesSky = TileColors(AppPalette.tileSky, AppPalette.accentSky);
  static const _tilesTeal = TileColors(
    AppPalette.tileTeal,
    AppPalette.accentTeal,
  );

  /// Every tile, for tests and the gallery.
  List<TileColors> get tiles => [
    pink,
    mint,
    lavender,
    peach,
    butter,
    sky,
    teal,
  ];

  static SemanticColors of(BuildContext context) =>
      Theme.of(context).extension<SemanticColors>()!;

  @override
  SemanticColors copyWith() => this;

  @override
  SemanticColors lerp(ThemeExtension<SemanticColors>? other, double t) =>
      t < 0.5 || other is! SemanticColors ? this : other;
}
