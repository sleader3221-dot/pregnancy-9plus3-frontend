import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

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

  /// Deck teal overline on any stage tint (accessible tone).
  final Color overlineOnStage;
  final Color cardSurface;

  static const light = SemanticColors(
    danger: AppColors.danger,
    onDanger: AppColors.white,
    dangerContainer: AppColors.dangerContainer,
    onDangerContainer: AppColors.ink,
    caution: AppColors.caution,
    onCaution: AppColors.ink,
    success: AppColors.primaryAccessible,
    ink: AppColors.ink,
    muted: AppColors.mutedAccessible,
    heart: AppColors.secondary,
    stagePregnancy: AppColors.stagePregnancy,
    stageBirth: AppColors.stageBirth,
    stageInfant: AppColors.stageInfant,
    stageToddler: AppColors.stageToddler,
    onStage: AppColors.ink,
    overlineOnStage: AppColors.primaryAccessible,
    cardSurface: AppColors.white,
  );

  /// Dark mode: navy deck surfaces; the danger red is lightened so it stays
  /// distinguishable and keeps 4.5:1 against the dark background.
  static const dark = SemanticColors(
    danger: AppColors.dangerOnDark,
    onDanger: AppColors.ink,
    dangerContainer: AppColors.dangerContainerDark,
    onDangerContainer: AppColors.white,
    caution: AppColors.caution,
    onCaution: AppColors.ink,
    success: AppColors.primaryOnDark,
    ink: AppColors.white,
    muted: AppColors.mutedOnDark,
    heart: AppColors.secondary,
    stagePregnancy: AppColors.stagePregnancy,
    stageBirth: AppColors.stageBirth,
    stageInfant: AppColors.stageInfant,
    stageToddler: AppColors.stageToddler,
    onStage: AppColors.ink,
    overlineOnStage: AppColors.primaryAccessible,
    cardSurface: AppColors.inkRaised,
  );

  static SemanticColors of(BuildContext context) =>
      Theme.of(context).extension<SemanticColors>()!;

  @override
  SemanticColors copyWith() => this;

  @override
  SemanticColors lerp(ThemeExtension<SemanticColors>? other, double t) =>
      t < 0.5 || other is! SemanticColors ? this : other;
}
