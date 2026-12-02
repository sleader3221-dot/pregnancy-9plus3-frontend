import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_palette.dart';
import 'app_spacing.dart';
import 'app_typography.dart';
import 'semantic_colors.dart';

/// Material 3 themes built from the deck mock-up palette ([AppPalette]).
///
/// `ColorScheme.fromSeed` only fills tonal roles the palette does not define;
/// every role the mock-ups define is overridden with the sampled value.
abstract final class AppTheme {
  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.rose,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppPalette.roseAccessible,
          onPrimary: AppPalette.white,
          primaryContainer: AppPalette.tilePink,
          onPrimaryContainer: AppPalette.ink,
          secondary: AppPalette.plum,
          onSecondary: AppPalette.white,
          secondaryContainer: AppPalette.tilePeach,
          onSecondaryContainer: AppPalette.ink,
          tertiary: AppColors.tertiary,
          onTertiary: AppPalette.ink,
          tertiaryContainer: AppPalette.tileLavender,
          onTertiaryContainer: AppPalette.ink,
          // Form errors are not warning signs: they must never use danger red.
          error: AppColors.tertiaryAccessible,
          onError: AppPalette.white,
          surface: AppPalette.blush,
          onSurface: AppPalette.body,
          onSurfaceVariant: AppPalette.muted,
          surfaceContainerLowest: AppPalette.white,
          surfaceContainerLow: AppPalette.white,
          surfaceContainer: AppPalette.white,
          surfaceContainerHigh: AppPalette.white,
          surfaceContainerHighest: AppPalette.tilePink,
          outline: AppPalette.muted,
          outlineVariant: const Color(0xFFEBD5E1),
        );
    return _build(scheme, SemanticColors.light);
  }

  static ThemeData dark() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.rose,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppPalette.roseOnDark,
          onPrimary: AppPalette.ink,
          primaryContainer: AppPalette.tilePink,
          onPrimaryContainer: AppPalette.ink,
          secondary: AppPalette.roseLight,
          onSecondary: AppPalette.ink,
          secondaryContainer: AppPalette.tilePeach,
          onSecondaryContainer: AppPalette.ink,
          tertiary: AppColors.tertiary,
          onTertiary: AppPalette.ink,
          tertiaryContainer: AppPalette.tileLavender,
          onTertiaryContainer: AppPalette.ink,
          error: AppColors.tertiary,
          onError: AppPalette.ink,
          surface: AppPalette.night,
          onSurface: AppPalette.white,
          onSurfaceVariant: AppPalette.mutedOnDark,
          surfaceContainerLowest: AppPalette.nightRaised,
          surfaceContainerLow: AppPalette.nightRaised,
          surfaceContainer: AppPalette.nightRaised,
          surfaceContainerHigh: AppPalette.nightRaised,
          outline: AppPalette.mutedOnDark,
          outlineVariant: const Color(0xFF4A3550),
        );
    return _build(scheme, SemanticColors.dark);
  }

  static ThemeData _build(ColorScheme scheme, SemanticColors semantic) {
    final text = AppTypography.textTheme(scheme.onSurface, semantic.ink);
    const cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppSpacing.cardRadius)),
    );
    const pill = StadiumBorder();
    const minButton = Size(
      AppSpacing.minTouchTarget,
      AppSpacing.minTouchTarget + 4,
    );
    const buttonPadding = EdgeInsetsDirectional.symmetric(
      horizontal: AppSpacing.xl,
      vertical: AppSpacing.md,
    );
    const fieldRadius = BorderRadius.all(
      Radius.circular(AppSpacing.tileRadius),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: AppTypography.family,
      fontFamilyFallback: AppTypography.fallback,
      textTheme: text,
      scaffoldBackgroundColor: scheme.surface,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      splashFactory: InkSparkle.splashFactory,
      extensions: [semantic],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: semantic.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: semantic.cardSurface,
        elevation: 3,
        shadowColor: semantic.shadow,
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsetsDirectional.zero,
        shape: cardShape,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: semantic.brand,
          foregroundColor: AppPalette.white,
          minimumSize: minButton,
          padding: buttonPadding,
          shape: pill,
          textStyle: text.labelLarge,
          elevation: 2,
          shadowColor: semantic.shadow,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: minButton,
          padding: buttonPadding,
          shape: pill,
          foregroundColor: scheme.primary,
          backgroundColor: semantic.cardSurface,
          side: BorderSide(color: scheme.primary, width: 1.5),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: minButton,
          shape: pill,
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
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.lg,
        ),
        border: const OutlineInputBorder(borderRadius: fieldRadius),
        enabledBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        labelStyle: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        helperStyle: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        helperMaxLines: 4,
        errorMaxLines: 4,
      ),
      chipTheme: ChipThemeData(
        labelStyle: text.labelLarge,
        backgroundColor: semantic.cardSurface,
        selectedColor: semantic.pink.background,
        side: BorderSide(color: scheme.outlineVariant),
        shape: pill,
        showCheckmark: false,
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
      ),
      listTileTheme: ListTileThemeData(
        minTileHeight: AppSpacing.minTouchTarget + AppSpacing.sm,
        titleTextStyle: text.titleSmall,
        subtitleTextStyle: text.bodyMedium,
        iconColor: scheme.primary,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(AppSpacing.tileRadius),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppPalette.white : null,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? semantic.brand : null,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: semantic.brand,
        thumbColor: semantic.brand,
        inactiveTrackColor: semantic.pink.background,
        trackHeight: 8,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: semantic.brand,
        linearTrackColor: semantic.pink.background,
        linearMinHeight: 8,
        borderRadius: BorderRadius.circular(AppSpacing.sm),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: semantic.pink.background,
          selectedForegroundColor: semantic.onStage,
          backgroundColor: semantic.cardSurface,
          foregroundColor: semantic.ink,
          side: BorderSide(color: scheme.outlineVariant),
          textStyle: text.labelMedium,
        ),
      ),
      expansionTileTheme: ExpansionTileThemeData(
        iconColor: scheme.primary,
        collapsedIconColor: scheme.onSurfaceVariant,
        shape: const Border(),
        collapsedShape: const Border(),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: semantic.cardSurface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(AppSpacing.heroRadius),
          ),
        ),
        titleTextStyle: text.titleLarge,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: semantic.cardSurface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.heroRadius),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: semantic.urgentSurface,
        contentTextStyle: text.bodyMedium?.copyWith(color: AppPalette.white),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(AppSpacing.tileRadius),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: semantic.cardSurface,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: WidgetStatePropertyAll(text.labelSmall),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
