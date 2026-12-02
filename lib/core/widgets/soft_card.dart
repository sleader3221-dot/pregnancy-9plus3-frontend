import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';

/// The mock-ups' floating card: rounded, soft rose shadow, white by default.
/// Uses a [Container] decoration so the danger-colour audit can see it.
class SoftCard extends StatelessWidget {
  const SoftCard({
    super.key,
    required this.child,
    this.color,
    this.gradient,
    this.onTap,
    this.padding = const EdgeInsetsDirectional.all(AppSpacing.lg),
    this.radius = AppSpacing.cardRadius,
    this.border,
    this.elevated = true,
    this.semanticLabel,
  });

  final Widget child;
  final Color? color;
  final Gradient? gradient;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double radius;
  final BoxBorder? border;
  final bool elevated;

  /// Label for the whole card when it is a single tap target.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final semantic = SemanticColors.of(context);
    final shape = BorderRadius.circular(radius);
    final content = Padding(padding: padding, child: child);
    return Container(
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? semantic.cardSurface) : null,
        gradient: gradient,
        borderRadius: shape,
        border: border,
        boxShadow: elevated
            ? [
                BoxShadow(
                  color: semantic.shadow,
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: shape,
        clipBehavior: Clip.antiAlias,
        child: onTap == null
            ? content
            : Semantics(
                button: true,
                label: semanticLabel,
                child: InkWell(onTap: onTap, child: content),
              ),
      ),
    );
  }
}

/// Title row used above card groups ("Your care overview", "Quick access").
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppSpacing.xl,
        bottom: AppSpacing.md,
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(title, style: theme.textTheme.titleLarge),
            ),
          ),
          if (action != null)
            TextButton(
              onPressed: onAction,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(action!),
                  const SizedBox(width: AppSpacing.xs),
                  const Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Rose gradient pill button (mock-up "Get Started" / "Save Today's Log").
class GradientPillButton extends StatelessWidget {
  const GradientPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    final enabled = onPressed != null;
    final colors = enabled
        ? [semantic.brand, semantic.heroGradient.first]
        : [theme.disabledColor, theme.disabledColor];
    final row = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall?.copyWith(color: semantic.onHero),
          ),
        ),
        if (icon != null) ...[
          const SizedBox(width: AppSpacing.sm),
          Icon(icon, color: semantic.onHero),
        ],
      ],
    );
    return Semantics(
      button: true,
      enabled: enabled,
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
          boxShadow: enabled
              ? [
                  BoxShadow(
                    color: semantic.shadow,
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.xl,
                vertical: AppSpacing.lg,
              ),
              child: row,
            ),
          ),
        ),
      ),
    );
  }
}

/// Small rose pill on a hero ("See baby growth →", "View >").
class HeroPill extends StatelessWidget {
  const HeroPill({
    super.key,
    required this.label,
    required this.onPressed,
    this.onDark = true,
  });

  final String label;
  final VoidCallback onPressed;

  /// White pill on a gradient (true) or pink pill on a white card (false).
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    final bg = onDark ? semantic.cardSurface : semantic.pink.background;
    final fg = semantic.brandOnTint;
    return Material(
      color: bg,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    label,
                    style: theme.textTheme.labelLarge?.copyWith(color: fg),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Icon(Icons.arrow_forward_rounded, size: 18, color: fg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
