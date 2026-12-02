import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_typography.dart';
import 'semantic_colors.dart';

/// Material 3 themes built from the deck tokens.
///
/// `ColorScheme.fromSeed` only fills tonal roles the deck does not define;
/// every role the deck defines is overridden with the extracted value.
abstract final class AppTheme {
  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.primaryAccessible,
          onPrimary: AppColors.white,
          primaryContainer: AppColors.stagePregnancy,
          onPrimaryContainer: AppColors.ink,
          secondary: AppColors.secondary,
          onSecondary: AppColors.ink,
          secondaryContainer: AppColors.stageInfant,
          onSecondaryContainer: AppColors.ink,
          tertiary: AppColors.tertiary,
          onTertiary: AppColors.ink,
          tertiaryContainer: AppColors.stageBirth,
          onTertiaryContainer: AppColors.ink,
          // Form errors are not warning signs: they must never use danger red.
          error: AppColors.tertiaryAccessible,
          onError: AppColors.white,
          surface: AppColors.surface,
          onSurface: AppColors.onSurface,
          onSurfaceVariant: AppColors.mutedAccessible,
          surfaceContainerLowest: AppColors.white,
          surfaceContainerLow: AppColors.white,
          surfaceContainer: AppColors.white,
          outline: AppColors.mutedAccessible,
        );
    return _build(scheme, SemanticColors.light);
  }

  static ThemeData dark() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.primaryOnDark,
          onPrimary: AppColors.ink,
          secondary: AppColors.secondary,
          onSecondary: AppColors.ink,
          tertiary: AppColors.tertiary,
          onTertiary: AppColors.ink,
          error: AppColors.tertiary,
          onError: AppColors.ink,
          surface: AppColors.ink,
          onSurface: AppColors.white,
          onSurfaceVariant: AppColors.mutedOnDark,
          surfaceContainerLowest: AppColors.inkRaised,
          surfaceContainerLow: AppColors.inkRaised,
          surfaceContainer: AppColors.inkRaised,
          outline: AppColors.mutedOnDark,
        );
    return _build(scheme, SemanticColors.dark);
  }

  static ThemeData _build(ColorScheme scheme, SemanticColors semantic) {
    final text = AppTypography.textTheme(scheme.onSurface, semantic.ink);
    const cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppSpacing.cardRadius)),
    );
    const buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppSpacing.buttonRadius)),
    );
    const minButton = Size(
      AppSpacing.minTouchTarget,
      AppSpacing.minTouchTarget,
    );
    const buttonPadding = EdgeInsetsDirectional.symmetric(
      horizontal: AppSpacing.xl,
      vertical: AppSpacing.md,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: AppTypography.family,
      fontFamilyFallback: AppTypography.fallback,
      textTheme: text,
      scaffoldBackgroundColor: scheme.surface,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      extensions: [semantic],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: semantic.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: semantic.cardSurface,
        elevation: 0,
        margin: EdgeInsetsDirectional.zero,
        shape: cardShape,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: minButton,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: minButton,
          padding: buttonPadding,
          shape: buttonShape,
          foregroundColor: scheme.primary,
          side: BorderSide(color: scheme.primary),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: minButton,
          shape: buttonShape,
          foregroundColor: scheme.primary,
          textStyle: text.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: minButton),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: semantic.cardSurface,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(AppSpacing.cardRadius),
          ),
        ),
        labelStyle: text.bodyMedium,
        helperStyle: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        helperMaxLines: 4,
        errorMaxLines: 4,
      ),
      chipTheme: ChipThemeData(labelStyle: text.labelLarge),
      listTileTheme: ListTileThemeData(
        minTileHeight: AppSpacing.minTouchTarget + AppSpacing.sm,
        titleTextStyle: text.titleSmall,
        subtitleTextStyle: text.bodyMedium,
        iconColor: semantic.ink,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: semantic.cardSurface,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: WidgetStatePropertyAll(text.labelSmall),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant),
      pageTransitionsTheme: const PageTransitionsTheme(),
    );
  }
}
