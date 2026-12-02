import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/deck_art.dart';
import '../../../core/widgets/format.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../core/widgets/warning_widgets.dart';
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
    for (final c in children) ...[ChildStageCard(child: c), cardGap],
  ];
}

/// "Next ANC check-up" card (mock-up slide 19).
class NextVisitCard extends ConsumerWidget {
  const NextVisitCard({super.key});

  static const cardKey = Key('next-visit-card');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final visit = ref.watch(nextVisitProvider);
    final today = ref.watch(todayProvider);
    void open() => context.push(Routes.anc);
    return SoftCard(
      key: cardKey,
      onTap: open,
      child: Row(
        children: [
          const ArtIcon(DeckArt.calendar, size: 56),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.nextVisit.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: semantic.brandOnTint,
                  ),
                ),
                Text(
                  visit == null
                      ? l10n.noVisitPlanned
                      : visitTypeLabel(context, ref, visit.type),
                  style: theme.textTheme.titleMedium,
                ),
                if (visit == null)
                  Text(
                    l10n.addVisitHint,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: semantic.muted,
                    ),
                  )
                else ...[
                  Text(
                    l10n.visitDateLine(
                      formatDate(context, visit.scheduledDate),
                    ),
                    style: theme.textTheme.bodyMedium,
                  ),
                  Text(
                    l10n.inDays(today.daysUntil(visit.scheduledDate)),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: semantic.brandOnTint,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          HeroPill(
            label: visit == null ? l10n.add : l10n.view,
            onPressed: open,
            onDark: false,
          ),
        ],
      ),
    );
  }
}

/// "Your care overview" 2 × 2 grid of pastel tiles with the deck's icons.
class CareOverviewGrid extends StatelessWidget {
  const CareOverviewGrid({super.key, this.week});

  /// Current content week, for the nutrition tile.
  final int? week;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final tiles = [
      _OverviewTile(
        art: DeckArt.heart,
        tile: semantic.pink,
        title: l10n.tileLogTitle,
        body: l10n.tileLogBody,
        route: Routes.wellness,
      ),
      _OverviewTile(
        art: DeckArt.nutrition,
        tile: semantic.mint,
        title: l10n.tileNutritionTitle,
        body: l10n.tileNutritionBody,
        route: week == null ? Routes.tips : Routes.weekPath(week!),
      ),
      _OverviewTile(
        art: DeckArt.stethoscope,
        tile: semantic.sky,
        title: l10n.tileCarePlanTitle,
        body: l10n.tileCarePlanBody,
        route: Routes.anc,
      ),
      _OverviewTile(
        art: DeckArt.baby,
        tile: semantic.lavender,
        title: l10n.tileBabyTitle,
        body: l10n.tileBabyBody,
        route: Routes.child,
      ),
    ];
    Widget row(Widget a, Widget b) => IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: a),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: b),
        ],
      ),
    );
    return Column(
      children: [
        row(tiles[0], tiles[1]),
        const SizedBox(height: AppSpacing.md),
        row(tiles[2], tiles[3]),
      ],
    );
  }
}

class _OverviewTile extends StatelessWidget {
  const _OverviewTile({
    required this.art,
    required this.tile,
    required this.title,
    required this.body,
    required this.route,
  });

  final DeckArt art;
  final TileColors tile;
  final String title;
  final String body;
  final String route;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return SoftCard(
      color: tile.background,
      padding: const EdgeInsetsDirectional.all(AppSpacing.md + 2),
      onTap: () => _go(context, route),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ArtIcon(art, size: 48),
          const SizedBox(height: AppSpacing.sm),
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              color: semantic.onStage,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Flexible(
                child: Text(
                  body,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Icon(Icons.arrow_forward_rounded, size: 16, color: tile.accent),
            ],
          ),
        ],
      ),
    );
  }
}

/// Tabs are switched with `go`; detail screens are pushed over the tabs.
void _go(BuildContext context, String route) {
  const tabs = {Routes.wellness, Routes.child, Routes.journey, Routes.more};
  if (tabs.contains(route)) {
    context.go(route);
  } else {
    context.push(route);
  }
}

/// "Today" check-in card (concept slide 6): hydration · mood · rest.
class TodayCard extends StatelessWidget {
  const TodayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return SoftCard(
      color: semantic.peach.background,
      onTap: () => _go(context, Routes.wellness),
      child: Row(
        children: [
          IconBubble(icon: Icons.water_drop_rounded, tile: semantic.sky),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.todayCheckIn.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: semantic.brandOnTint,
                  ),
                ),
                Text(
                  l10n.todayItems,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: semantic.onStage),
        ],
      ),
    );
  }
}

/// "Your daily tip" card. The tip text comes from the bundled content
/// (shared tips), rotating by date; nothing is written here.
class DailyTipCard extends ConsumerWidget {
  const DailyTipCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final tips = ref.watch(contentProvider).shared.tips;
    if (tips.isEmpty) return const SizedBox.shrink();
    final tip = tips[ref.watch(todayProvider).epochDay % tips.length];
    return SoftCard(
      color: semantic.butter.background,
      onTap: () => context.push(Routes.tips),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        l10n.dailyTip,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: semantic.onStage,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    ExcludeSemantics(
                      child: Icon(
                        Icons.lightbulb_rounded,
                        color: semantic.butter.accent,
                        size: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  tip.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
                Text(
                  tip.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          const ArtIcon(DeckArt.nutrition, size: 56),
        ],
      ),
    );
  }
}

/// "Quick access" row (mock-up slide 2): baby development, vaccines,
/// reminders and emergency help.
class QuickAccessRow extends StatelessWidget {
  const QuickAccessRow({super.key, this.week});

  final int? week;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = [
      _QuickTile(
        art: DeckArt.growth,
        label: l10n.quickBabyDevelopment,
        onTap: () =>
            _go(context, week == null ? Routes.child : Routes.weekPath(week!)),
      ),
      _QuickTile(
        art: DeckArt.vaccine,
        label: l10n.quickVaccines,
        onTap: () => _go(context, Routes.child),
      ),
      _QuickTile(
        art: DeckArt.calendar,
        label: l10n.remindersTitle,
        onTap: () => _go(context, Routes.reminders),
      ),
      const _EmergencyTile(),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final scale = MediaQuery.textScalerOf(context).scale(1);
        final columns = box.maxWidth / 4 >= 80 && scale <= 1.3 ? 4 : 2;
        const gap = AppSpacing.sm;
        final width = (box.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final item in items) SizedBox(width: width, child: item),
          ],
        );
      },
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.art,
    required this.label,
    required this.onTap,
  });

  final DeckArt art;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SoftCard(
    onTap: onTap,
    radius: AppSpacing.tileRadius,
    padding: const EdgeInsetsDirectional.symmetric(
      horizontal: AppSpacing.xs,
      vertical: AppSpacing.md,
    ),
    child: Column(
      children: [
        ArtIcon(art, size: 44),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    ),
  );
}

class _EmergencyTile extends StatelessWidget {
  const _EmergencyTile();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    return WarningSurface(
      child: SoftCard(
        onTap: () => openWarningSigns(context),
        color: semantic.dangerContainer,
        radius: AppSpacing.tileRadius,
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.md,
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: semantic.danger,
                borderRadius: BorderRadius.circular(AppSpacing.md),
              ),
              child: Icon(Icons.emergency_rounded, color: semantic.onDanger),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.warningSignsTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: semantic.onDangerContainer),
            ),
          ],
        ),
      ),
    );
  }
}
