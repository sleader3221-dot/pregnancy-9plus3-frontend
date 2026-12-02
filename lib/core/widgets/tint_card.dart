import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';

/// The deck's rounded, tinted card: an overline label, a title and optional
/// body. Used for stage, next-visit, today and quick-access cards.
class TintCard extends StatelessWidget {
  const TintCard({
    super.key,
    required this.overline,
    this.title,
    required this.color,
    this.body,
    this.icon,
    this.onTap,
    this.trailing,
    this.child,
  });

  final String overline;
  final String? title;
  final Color color;
  final String? body;
  final IconData? icon;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final content = Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Icon(icon, color: semantic.onStage),
            const SizedBox(width: AppSpacing.md),
          ],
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
            Icon(Icons.chevron_right, color: semantic.onStage),
        ],
      ),
    );
    return Material(
      color: color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(AppSpacing.cardRadius)),
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap == null ? content : InkWell(onTap: onTap, child: content),
    );
  }
}
