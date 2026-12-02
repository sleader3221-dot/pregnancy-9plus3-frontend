import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/content/content_repository.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/deck_art.dart';
import '../../../core/widgets/journey_stepper.dart';
import '../../../core/widgets/review_badge.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../domain/uip_schedule.dart';
import '../../pregnancy/presentation/journey_screen.dart';
import 'child_stage_card.dart';

/// Baby tab (deck slide 11): baby this week, the 9 + 3 stages, and the UIP
/// vaccination schedule as a personal tracker (rule S6).
class BabyScreen extends ConsumerWidget {
  const BabyScreen({super.key});

  static const scheduleKey = Key('baby-vaccine-schedule');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final stage = ref.watch(pregnancyStageProvider);
    final children = ref.watch(childrenProvider).value ?? const [];
    final content = ref.watch(contentProvider);

    return AppScaffold(
      title: l10n.babyTitle,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.babyTitle, style: theme.textTheme.headlineSmall),
          Text(
            l10n.tileBabyBody,
            style: theme.textTheme.bodyMedium?.copyWith(color: semantic.muted),
          ),
        ],
      ),
      children: [
        for (final c in children) ...[ChildStageCard(child: c), cardGap],
        if (stage != null) ...[
          SoftCard(
            color: semantic.pink.background,
            onTap: () => context.push(Routes.weekPath(stage.contentWeek)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.cardBaby.toUpperCase(),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: semantic.brandOnTint,
                            ),
                          ),
                          Text(
                            l10n.weekOf40(stage.contentWeek),
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: semantic.onStage,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const DeckIllustration(
                      DeckImages.babyWomb,
                      width: 96,
                      height: 108,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  content.week(stage.contentWeek).baby,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                HeroPill(
                  label: l10n.openWeek,
                  onDark: false,
                  onPressed: () =>
                      context.push(Routes.weekPath(stage.contentWeek)),
                ),
              ],
            ),
          ),
          cardGap,
          SoftCard(
            color: semantic.lavender.background,
            child: Row(
              children: [
                const ArtIcon(DeckArt.growth, size: 52),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    l10n.growthAfterBirth,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: semantic.onStage,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        SectionHeader(title: l10n.vaccineSchedule),
        const _VaccineSchedule(key: scheduleKey),
        SectionHeader(title: l10n.childJourney),
        JourneyStepper(current: currentJourneyStage(ref)),
      ],
    );
  }
}

class _VaccineSchedule extends ConsumerWidget {
  const _VaccineSchedule({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final uip = ref.watch(contentCatalogProvider).config.uip;
    final labels = ref.watch(contentProvider).vaccines;
    String ageText(UipAgeGroup g) {
      if (g.months != null) return l10n.ageMonths(g.months!);
      final days = g.days!;
      if (days == 0) return l10n.atBirth;
      return days % 7 == 0 ? l10n.ageWeeks(days ~/ 7) : l10n.ageDays(days);
    }

    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const ArtIcon(DeckArt.vaccine, size: 44),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  l10n.vaccineTrackerNote,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ReviewBadge(pending: uip.requiresReview),
          for (final group in uip.childDosesByAge()) ...[
            const Divider(height: AppSpacing.xl),
            Text(
              ageText(group),
              style: theme.textTheme.titleSmall?.copyWith(
                color: semantic.brandOnTint,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final dose in group.doses)
                  Container(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs + 2,
                    ),
                    decoration: BoxDecoration(
                      color: semantic.peach.background,
                      borderRadius: BorderRadius.circular(AppSpacing.lg),
                    ),
                    child: Text(
                      dose.endemicOnly
                          ? '${labels.label(dose.labelKey)} · '
                                '${l10n.endemicNote}'
                          : labels.label(dose.labelKey),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: semantic.onStage,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
