import 'package:material_ui/material_ui.dart';

import '../l10n/gen/app_localizations.dart';
import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';

/// The 9 + 3 journey (deck slide 5): Pregnancy → Birth → 0–12 months →
/// 1–3 years. The current stage is highlighted and announced.
enum JourneyStage { pregnancy, birth, infant, toddler }

class JourneyStepper extends StatelessWidget {
  const JourneyStepper({super.key, required this.current});

  final JourneyStage current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    final stages = [
      (
        JourneyStage.pregnancy,
        l10n.stagePregnancyLabel,
        l10n.journeyPregnancyBody,
        semantic.pink,
        Icons.pregnant_woman_rounded,
      ),
      (
        JourneyStage.birth,
        l10n.stageBirthLabel,
        l10n.journeyBirthBody,
        semantic.lavender,
        Icons.child_friendly_rounded,
      ),
      (
        JourneyStage.infant,
        l10n.stageInfantLabel,
        l10n.journeyInfantBody,
        semantic.peach,
        Icons.vaccines_rounded,
      ),
      (
        JourneyStage.toddler,
        l10n.stageToddlerLabel,
        l10n.journeyToddlerBody,
        semantic.sky,
        Icons.directions_walk_rounded,
      ),
    ];
    return Column(
      children: [
        for (final (i, (stage, title, body, tile, icon)) in stages.indexed) ...[
          Semantics(
            selected: stage == current,
            child: Container(
              padding: const EdgeInsetsDirectional.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: tile.background,
                borderRadius: BorderRadius.circular(AppSpacing.tileRadius),
                border: stage == current
                    ? Border.all(color: semantic.brand, width: 2)
                    : null,
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: semantic.cardSurface,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: tile.accent),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title.toUpperCase(),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: tile.accent,
                          ),
                        ),
                        Text(
                          body,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: semantic.onStage,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (stage == current)
                    Container(
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: semantic.cardSurface,
                        borderRadius: BorderRadius.circular(AppSpacing.md),
                      ),
                      child: Text(
                        l10n.youAreHere,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: semantic.brandOnTint,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (i < stages.length - 1)
            ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: AppSpacing.xs,
                ),
                child: Icon(
                  Icons.arrow_downward_rounded,
                  size: 20,
                  color: semantic.heart,
                ),
              ),
            ),
        ],
      ],
    );
  }
}
