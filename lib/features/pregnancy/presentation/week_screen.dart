import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/deck_art.dart';
import '../../../core/widgets/decor.dart';
import '../../../core/widgets/format.dart';
import '../../../core/widgets/review_badge.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../core/widgets/warning_widgets.dart';
import '../../../domain/pregnancy_dates.dart';

/// Week card (PDF layout): header → Baby this week · Your body · Eat well ·
/// Appointments · Healthy habit · Movements · Warning signs. Each expands.
class WeekScreen extends ConsumerWidget {
  const WeekScreen({super.key, required this.week});

  /// Displayed week (1–42). Weeks 41–42 show week-40 content.
  final int week;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final content = ref.watch(contentProvider);
    final stage = ref.watch(pregnancyStageProvider);
    final shown = week.clamp(1, 42);
    final data = content.week(shown);
    final isCurrent = stage != null && stage.displayWeek == shown;
    final pastDue = shown > 40 || (isCurrent && stage.pastDueDate);
    final shared = content.shared;
    final movement = movementBlockForWeek(shown);

    return AppScaffold(
      title: l10n.weekTitle(shown),
      children: [
        _WeekHero(
          stageText: stageLabel(l10n, data.stage),
          title: l10n.weekOf40(data.week),
          subtitle: isCurrent
              ? l10n.gestationalAge(stage.weeks, stage.days)
              : null,
          progress: shown / 40,
          progressLabel: l10n.weekProgressLabel(shown),
          badge: ReviewBadge(pending: content.pendingReview('weeks')),
        ),
        if (pastDue) ...[
          const SizedBox(height: AppSpacing.md),
          _Banner(text: l10n.pastDueBanner),
        ],
        const SizedBox(height: AppSpacing.md),
        _Section(
          art: DeckArt.baby,
          icon: Icons.child_care,
          title: l10n.cardBaby,
          body: data.baby,
          initiallyExpanded: true,
        ),
        _Section(
          icon: Icons.self_improvement,
          title: l10n.cardBody,
          body: data.body,
        ),
        _Section(
          art: DeckArt.nutrition,
          icon: Icons.restaurant,
          title: l10n.cardEat,
          body: shared.block('food'),
        ),
        _Section(
          art: DeckArt.stethoscope,
          icon: Icons.event_note,
          title: l10n.cardAppointments,
          body: data.checkups,
        ),
        _Section(
          icon: Icons.spa_outlined,
          title: l10n.cardHabit,
          body: shared.block('healthy_habits'),
        ),
        _Section(
          art: DeckArt.heart,
          icon: Icons.favorite_border,
          title: l10n.cardMovements,
          body: shared.block(movement.key),
          initiallyExpanded: movement == MovementBlock.monitor,
          extra: movement == MovementBlock.monitor
              ? _Banner(text: l10n.movementAlert, icon: Icons.child_care)
              : null,
        ),
        _WarningSection(body: shared.block('warning_signs_pregnancy')),
        _Section(
          icon: Icons.sentiment_satisfied_alt,
          title: l10n.cardReassurance,
          body: shared.block('reassurance'),
        ),
        _Section(
          icon: Icons.lightbulb_outline,
          title: l10n.cardMyth,
          body: shared.block('myths'),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            if (shown > 1)
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.chevron_left),
                  label: Text(l10n.previousWeek),
                  onPressed: () =>
                      context.pushReplacement(Routes.weekPath(shown - 1)),
                ),
              ),
            if (shown > 1 && shown < 42) const SizedBox(width: AppSpacing.sm),
            if (shown < 42)
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.chevron_right),
                  label: Text(l10n.nextWeek),
                  onPressed: () =>
                      context.pushReplacement(Routes.weekPath(shown + 1)),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        TextButton.icon(
          icon: const Icon(Icons.tips_and_updates_outlined),
          label: Text(l10n.tipsForEveryWeek),
          onPressed: () => context.push(Routes.tips),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.icon,
    required this.title,
    required this.body,
    this.art,
    this.initiallyExpanded = false,
    this.extra,
  });

  final IconData icon;
  final DeckArt? art;
  final String title;
  final String body;
  final bool initiallyExpanded;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
      child: SoftCard(
        padding: EdgeInsetsDirectional.zero,
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          tilePadding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          leading: art != null
              ? ArtIcon(art!, size: 44)
              : IconBubble(icon: icon, tile: semantic.pink, size: 44),
          title: Text(title, style: theme.textTheme.titleMedium),
          childrenPadding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(body, style: theme.textTheme.bodyMedium),
            if (extra != null) ...[
              const SizedBox(height: AppSpacing.md),
              extra!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Week header: rose gradient, baby illustration, progress (slide 9).
class _WeekHero extends StatelessWidget {
  const _WeekHero({
    required this.stageText,
    required this.title,
    required this.progress,
    required this.progressLabel,
    required this.badge,
    this.subtitle,
  });

  final String stageText;
  final String title;
  final String? subtitle;
  final double progress;
  final String progressLabel;
  final Widget badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final onHero = semantic.onHero;
    return SoftCard(
      radius: AppSpacing.heroRadius,
      padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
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
                    Text(
                      stageText.toUpperCase(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: onHero,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      title,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: onHero,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: onHero,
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
          const SizedBox(height: AppSpacing.md),
          HeartProgressBar(
            value: progress,
            onGradient: true,
            semanticLabel: progressLabel,
          ),
          const SizedBox(height: AppSpacing.md),
          badge,
        ],
      ),
    );
  }
}

class _WarningSection extends StatelessWidget {
  const _WarningSection({required this.body});

  final String body;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    return WarningSurface(
      child: Padding(
        padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
        child: Card(
          color: semantic.dangerContainer,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            side: BorderSide(color: semantic.danger, width: 2),
          ),
          child: ExpansionTile(
            initiallyExpanded: true,
            leading: Icon(Icons.emergency, color: semantic.danger),
            iconColor: semantic.onDangerContainer,
            collapsedIconColor: semantic.onDangerContainer,
            title: Text(
              l10n.cardWarning,
              style: theme.textTheme.titleMedium?.copyWith(
                color: semantic.onDangerContainer,
              ),
            ),
            shape: const Border(),
            collapsedShape: const Border(),
            childrenPadding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                body,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: semantic.onDangerContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: semantic.danger,
                  foregroundColor: semantic.onDanger,
                ),
                icon: const Icon(Icons.emergency),
                label: Text(l10n.showWarningSigns),
                onPressed: () => openWarningSigns(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.text, this.icon = Icons.info_outline});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final semantic = SemanticColors.of(context);
    return Container(
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: semantic.caution,
        borderRadius: BorderRadius.circular(AppSpacing.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: semantic.onCaution),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(color: semantic.onCaution),
            ),
          ),
        ],
      ),
    );
  }
}
