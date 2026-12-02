import 'package:material_ui/material_ui.dart';

import '../config/build_config.dart';
import '../l10n/gen/app_localizations.dart';
import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';

/// Rule S9: marks content still awaiting clinician review in debug/demo builds.
class ReviewBadge extends StatelessWidget {
  const ReviewBadge({super.key, required this.pending, this.forceVisible});

  final bool pending;

  /// Overrides the build-flag check (tests and the gallery).
  final bool? forceVisible;

  @override
  Widget build(BuildContext context) {
    final visible = forceVisible ?? BuildConfig.showReviewBadges;
    if (!pending || !visible) return const SizedBox.shrink();
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(AppSpacing.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.rate_review_outlined, size: 18, color: semantic.onStage),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: Text(
              AppLocalizations.of(context).pendingClinicalReview,
              style: theme.textTheme.labelSmall?.copyWith(
                color: semantic.onStage,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
