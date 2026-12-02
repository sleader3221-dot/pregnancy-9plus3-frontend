import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/tint_card.dart';
import '../../anc/presentation/visit_labels.dart';
import '../../child_immunisation/presentation/child_stage_card.dart';

/// Child stage cards (after birth) shown under the greeting.
List<Widget> homeStageExtras(
  BuildContext context,
  WidgetRef ref, {
  required bool hasPregnancy,
}) {
  final children = ref.watch(childrenProvider).value ?? const [];
  return [
    for (final c in children) ...[
      ChildStageCard(child: c),
      const SizedBox(height: AppSpacing.md),
    ],
  ];
}

class NextVisitCard extends ConsumerWidget {
  const NextVisitCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final visit = ref.watch(nextVisitProvider);
    final today = ref.watch(todayProvider);
    return TintCard(
      overline: l10n.nextVisit,
      title: visit == null
          ? l10n.noVisitPlanned
          : l10n.visitInDays(
              visitTypeLabel(context, ref, visit.type),
              today.daysUntil(visit.scheduledDate),
            ),
      body: visit == null ? l10n.addVisitHint : null,
      color: Theme.of(context).colorScheme.secondaryContainer,
      icon: Icons.event_available,
      onTap: () => context.push(Routes.anc),
    );
  }
}

class TodayCard extends StatelessWidget {
  const TodayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return TintCard(
      overline: l10n.today,
      title: l10n.todayItems,
      color: Theme.of(context).colorScheme.tertiaryContainer,
      icon: Icons.water_drop_outlined,
      onTap: () => context.push(Routes.wellness),
    );
  }
}

class QuickAccessCard extends StatelessWidget {
  const QuickAccessCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    Widget tile(IconData icon, String label, String route) => Expanded(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.xs),
        child: Material(
          color: semantic.cardSurface,
          borderRadius: BorderRadius.circular(AppSpacing.md),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.md),
            onTap: () => context.push(route),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                vertical: AppSpacing.md,
                horizontal: AppSpacing.xs,
              ),
              child: Column(
                children: [
                  Icon(icon, color: theme.colorScheme.primary),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelLarge,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return TintCard(
      overline: l10n.quickAccess,
      color: semantic.stageToddler,
      trailing: const SizedBox.shrink(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          tile(Icons.favorite_border, l10n.myHealth, Routes.wellness),
          tile(Icons.child_friendly, l10n.baby, Routes.child),
          tile(Icons.notifications_none, l10n.remindersTitle, Routes.reminders),
        ],
      ),
    );
  }
}
