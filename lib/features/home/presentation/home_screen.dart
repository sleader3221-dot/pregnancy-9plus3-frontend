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
import '../../../core/widgets/decor.dart';
import '../../../core/widgets/format.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../core/widgets/tint_card.dart';
import '../../../core/widgets/warning_widgets.dart';
import '../../../domain/pregnancy_dates.dart';
import 'home_extensions.dart';

/// Home, as in the deck's app mock-ups (slides 2 and 19) and concept slide 6:
/// greeting → week hero → next check-up → care overview → today → daily tip
/// → quick access → red-flag alert.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const stageCardKey = Key('home-stage-card');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(profileProvider).value;
    final stage = ref.watch(pregnancyStageProvider);

    return AppScaffold(
      title: l10n.appTitle,
      header: _Greeting(name: profile?.displayName ?? ''),
      actions: [
        IconButton(
          tooltip: l10n.remindersTitle,
          icon: const Icon(Icons.notifications_none_rounded),
          onPressed: () => context.push(Routes.reminders),
        ),
      ],
      children: [
        if (stage != null) ...[
          _WeekHero(stage: stage),
          if (stage.beyond42Weeks) ...[cardGap, const _Beyond42Card()],
          cardGap,
        ],
        ...homeStageExtras(context, ref, hasPregnancy: stage != null),
        const NextVisitCard(),
        SectionHeader(title: l10n.careOverview),
        CareOverviewGrid(week: stage?.contentWeek),
        cardGap,
        const TodayCard(),
        cardGap,
        const DailyTipCard(),
        SectionHeader(title: l10n.quickAccess),
        QuickAccessRow(week: stage?.contentWeek),
        cardGap,
        const WarningSignsEntryCard(),
      ],
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                l10n.greeting(name),
                style: theme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            ExcludeSemantics(
              child: Icon(Icons.favorite_rounded, color: semantic.heart),
            ),
          ],
        ),
        Text(
          l10n.homeSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(color: semantic.muted),
        ),
      ],
    );
  }
}

/// The rose "Week 24" hero with the baby illustration and a heart progress
/// bar. Shows which source the due date comes from (rule S5).
class _WeekHero extends StatelessWidget {
  const _WeekHero({required this.stage});

  final PregnancyStage stage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final onHero = semantic.onHero;
    final source = stage.source == EddSource.clinician
        ? l10n.eddSourceClinician
        : l10n.eddSourceLmp;
    void open() => context.push(Routes.weekPath(stage.contentWeek));
    return SoftCard(
      key: HomeScreen.stageCardKey,
      onTap: open,
      radius: AppSpacing.heroRadius,
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      gradient: LinearGradient(
        begin: AlignmentDirectional.topStart,
        end: AlignmentDirectional.bottomEnd,
        colors: semantic.heroGradient,
        stops: const [0, 0.55, 1],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            l10n.pregnancyJourney,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: onHero,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        ExcludeSemantics(
                          child: Icon(
                            Icons.auto_awesome_rounded,
                            size: 18,
                            color: onHero,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.weekTitle(stage.displayWeek),
                      style: theme.textTheme.displaySmall?.copyWith(
                        color: onHero,
                      ),
                    ),
                    Text(
                      l10n.trimesterInBrackets(
                        trimesterLabel(l10n, stage.trimester),
                      ),
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: onHero,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.gestationalAge(stage.weeks, stage.days),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: onHero,
                      ),
                    ),
                  ],
                ),
              ),
              const DeckIllustration(
                DeckImages.babyWomb,
                width: 116,
                height: 130,
                fit: BoxFit.contain,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '${l10n.dueDate(formatDate(context, stage.activeEdd))} · $source',
            style: theme.textTheme.bodyMedium?.copyWith(color: onHero),
          ),
          if (stage.pastDueDate) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.pastDueBanner,
              style: theme.textTheme.titleSmall?.copyWith(color: onHero),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          HeartProgressBar(
            value: stage.displayWeek / 40,
            onGradient: true,
            semanticLabel: l10n.weekProgressLabel(stage.displayWeek),
          ),
          const SizedBox(height: AppSpacing.md),
          HeroPill(label: l10n.seeBabyGrowth, onPressed: open),
        ],
      ),
    );
  }
}

class _Beyond42Card extends ConsumerWidget {
  const _Beyond42Card();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final number = ref.watch(contentCatalogProvider).config.emergency;
    return TintCard(
      overline: l10n.contactMaternityUnit,
      title: l10n.contactMaternityUnitBody,
      color: semantic.caution,
      icon: Icons.local_hospital_rounded,
      trailing: const SizedBox.shrink(),
      onTap: () => openWarningSigns(context),
      body: l10n.callEmergency(number.emergencyNumber),
    );
  }
}
