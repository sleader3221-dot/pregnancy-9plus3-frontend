import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/format.dart';
import '../../../core/widgets/review_badge.dart';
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
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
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
        Container(
          padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: semantic.stagePregnancy,
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stageLabel(l10n, data.stage).toUpperCase(),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: semantic.overlineOnStage,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.weekOf40(data.week),
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: semantic.onStage,
                ),
              ),
              if (isCurrent)
                Text(
                  l10n.gestationalAge(stage.weeks, stage.days),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
              const SizedBox(height: AppSpacing.sm),
              ReviewBadge(pending: content.pendingReview('weeks')),
            ],
          ),
        ),
        if (pastDue) ...[
          const SizedBox(height: AppSpacing.md),
          _Banner(text: l10n.pastDueBanner),
        ],
        const SizedBox(height: AppSpacing.md),
        _Section(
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
          icon: Icons.restaurant,
          title: l10n.cardEat,
          body: shared.block('food'),
        ),
        _Section(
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
    this.initiallyExpanded = false,
    this.extra,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool initiallyExpanded;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          leading: Icon(icon, color: theme.colorScheme.primary),
          title: Text(title, style: theme.textTheme.titleMedium),
          shape: const Border(),
          collapsedShape: const Border(),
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
