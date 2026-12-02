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
import '../../../core/widgets/format.dart';
import '../../../core/widgets/tint_card.dart';
import '../../../core/widgets/warning_widgets.dart';
import '../../../domain/pregnancy_dates.dart';
import 'home_extensions.dart';

/// Deck slide 6: greeting → stage → next visit → today → quick access →
/// warning signs.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const stageCardKey = Key('home-stage-card');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final profile = ref.watch(profileProvider).value;
    final stage = ref.watch(pregnancyStageProvider);
    const gap = SizedBox(height: AppSpacing.md);

    return AppScaffold(
      title: l10n.appTitle,
      actions: [
        IconButton(
          tooltip: l10n.settingsTitle,
          icon: const Icon(Icons.settings_outlined),
          onPressed: () => context.push(Routes.settings),
        ),
      ],
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                l10n.greeting(profile?.displayName ?? ''),
                style: theme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            ExcludeSemantics(
              child: Icon(Icons.favorite, color: semantic.heart),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        if (stage != null) ...[
          _PregnancyStageCard(stage: stage),
          if (stage.beyond42Weeks) ...[gap, const _Beyond42Card()],
          gap,
        ],
        ...homeStageExtras(context, ref, hasPregnancy: stage != null),
        const NextVisitCard(),
        gap,
        const TodayCard(),
        gap,
        const QuickAccessCard(),
        gap,
        const WarningSignsEntryCard(),
      ],
    );
  }
}

class _PregnancyStageCard extends ConsumerWidget {
  const _PregnancyStageCard({required this.stage});

  final PregnancyStage stage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final source = stage.source == EddSource.clinician
        ? l10n.eddSourceClinician
        : l10n.eddSourceLmp;
    return TintCard(
      key: HomeScreen.stageCardKey,
      overline: l10n.pregnancyJourney,
      title: l10n.weekTrimester(
        stage.displayWeek,
        trimesterLabel(l10n, stage.trimester),
      ),
      body:
          '${l10n.gestationalAge(stage.weeks, stage.days)}\n'
          '${l10n.dueDate(formatDate(context, stage.activeEdd))} · $source',
      color: semantic.stagePregnancy,
      icon: Icons.pregnant_woman,
      onTap: () => context.push(Routes.weekPath(stage.contentWeek)),
      child: stage.pastDueDate
          ? Text(
              l10n.pastDueBanner,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(color: semantic.onStage),
            )
          : null,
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
      icon: Icons.local_hospital,
      trailing: const SizedBox.shrink(),
      onTap: () => openWarningSigns(context),
      body: l10n.callEmergency(number.emergencyNumber),
    );
  }
}
