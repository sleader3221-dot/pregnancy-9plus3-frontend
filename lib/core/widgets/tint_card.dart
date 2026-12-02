import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';
import 'soft_card.dart';

/// A pastel mock-up tile: an overline label, a title and optional body.
/// Used for stage, child and info cards.
class TintCard extends StatelessWidget {
  const TintCard({
    super.key,
    required this.overline,
    this.title,
    required this.color,
    this.body,
    this.icon,
    this.leading,
    this.onTap,
    this.trailing,
    this.child,
  });

  final String overline;
  final String? title;
  final Color color;
  final String? body;
  final IconData? icon;

  /// Replaces [icon] (for example a deck [ArtIcon]).
  final Widget? leading;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final lead =
        leading ??
        (icon == null
            ? null
            : Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: semantic.cardSurface.withValues(alpha: 0.85),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: semantic.overlineOnStage),
              ));
    return SoftCard(
      color: color,
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (lead != null) ...[lead, const SizedBox(width: AppSpacing.md)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  overline.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: semantic.overlineOnStage,
                  ),
                ),
                if (title != null && title!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    title!,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: semantic.onStage,
                    ),
                  ),
                ],
                if (body != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    body!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: semantic.onStage,
                    ),
                  ),
                ],
                if (child != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  child!,
                ],
              ],
            ),
          ),
          ?trailing,
          if (onTap != null && trailing == null)
            Icon(Icons.chevron_right_rounded, color: semantic.onStage),
        ],
      ),
    );
  }
}
