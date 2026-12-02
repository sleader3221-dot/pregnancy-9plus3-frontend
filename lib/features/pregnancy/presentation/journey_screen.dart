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
import '../../../core/widgets/format.dart';
import '../../../core/widgets/journey_stepper.dart';
import '../../../core/widgets/soft_card.dart';
import '../../anc/presentation/visit_labels.dart';
import '../../child_immunisation/presentation/child_stage_card.dart';

/// Where the family is on the 9 + 3 journey (deck slide 5).
JourneyStage currentJourneyStage(WidgetRef ref) {
  final children = ref.watch(childrenProvider).value ?? const [];
  if (children.isEmpty) return JourneyStage.pregnancy;
  final age = childAgeOf(ref, children.first);
  return age.chronologicalMonths < 12
      ? JourneyStage.infant
      : JourneyStage.toddler;
}

/// Journey tab: week-by-week strip, this week, care plan and the 9 + 3
/// stages (deck slides 5 and 9).
class JourneyScreen extends ConsumerWidget {
  const JourneyScreen({super.key});

  static const weekStripKey = Key('journey-week-strip');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final stage = ref.watch(pregnancyStageProvider);
    final content = ref.watch(contentProvider);
    final visit = ref.watch(nextVisitProvider);
    final today = ref.watch(todayProvider);

    return AppScaffold(
      title: l10n.journeyTitle,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.journeyTitle, style: theme.textTheme.headlineSmall),
          Text(
            l10n.journeySubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(color: semantic.muted),
          ),
        ],
      ),
      children: [
        if (stage != null) ...[
          SectionHeader(title: l10n.weekByWeek),
          _WeekStrip(current: stage.displayWeek),
          cardGap,
          _ThisWeekCard(
            week: stage.contentWeek,
            displayWeek: stage.displayWeek,
            text: content.week(stage.contentWeek).baby,
          ),
          cardGap,
        ],
        _LinkCard(
          art: DeckArt.stethoscope,
          tile: semantic.sky,
          title: l10n.ancTitle,
          body: visit == null
              ? l10n.carePlanBody
              : '${visitTypeLabel(context, ref, visit.type)} · '
                    '${formatDate(context, visit.scheduledDate)} · '
                    '${l10n.inDays(today.daysUntil(visit.scheduledDate))}',
          onTap: () => context.push(Routes.anc),
        ),
        cardGap,
        _LinkCard(
          art: DeckArt.calendar,
          tile: semantic.pink,
          title: l10n.remindersTitle,
          body: l10n.remindersUpcoming,
          onTap: () => context.push(Routes.reminders),
        ),
        cardGap,
        _LinkCard(
          art: DeckArt.nutrition,
          tile: semantic.mint,
          title: l10n.tipsForEveryWeek,
          body: content.shared.tipsTitle,
          onTap: () => context.push(Routes.tips),
        ),
        SectionHeader(title: l10n.childJourney),
        JourneyStepper(current: currentJourneyStage(ref)),
      ],
    );
  }
}

class _WeekStrip extends StatefulWidget {
  const _WeekStrip({required this.current});

  final int current;

  @override
  State<_WeekStrip> createState() => _WeekStripState();
}

class _WeekStripState extends State<_WeekStrip> {
  static const _itemWidth = 64.0;
  late final _controller = ScrollController(
    initialScrollOffset: ((widget.current - 3) * (_itemWidth + AppSpacing.sm))
        .clamp(0, double.infinity),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return SizedBox(
      key: JourneyScreen.weekStripKey,
      height: 84,
      child: ListView.separated(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        itemCount: 42,
        clipBehavior: Clip.none,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, i) {
          final week = i + 1;
          final selected = week == widget.current;
          final past = week < widget.current;
          return Semantics(
            selected: selected,
            button: true,
            label: l10n.weekTitle(week),
            excludeSemantics: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppSpacing.tileRadius),
              onTap: () => context.push(Routes.weekPath(week)),
              child: Ink(
                width: _itemWidth,
                decoration: BoxDecoration(
                  gradient: selected
                      ? LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: semantic.heroGradient.take(2).toList(),
                        )
                      : null,
                  color: selected
                      ? null
                      : past
                      ? semantic.pink.background
                      : semantic.cardSurface,
                  borderRadius: BorderRadius.circular(AppSpacing.tileRadius),
                  boxShadow: selected
                      ? [BoxShadow(color: semantic.shadow, blurRadius: 10)]
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l10n.weekShort,
                      maxLines: 1,
                      overflow: TextOverflow.fade,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: selected ? semantic.onHero : semantic.muted,
                      ),
                    ),
                    Text(
                      '$week',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: selected ? semantic.onHero : semantic.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ThisWeekCard extends StatelessWidget {
  const _ThisWeekCard({
    required this.week,
    required this.displayWeek,
    required this.text,
  });

  final int week;
  final int displayWeek;
  final String text;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return SoftCard(
      color: semantic.pink.background,
      onTap: () => context.push(Routes.weekPath(week)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.thisWeek.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: semantic.brandOnTint,
                  ),
                ),
                Text(
                  l10n.weekOf40(displayWeek.clamp(1, 40)),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  text,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                HeroPill(
                  label: l10n.openWeek,
                  onDark: false,
                  onPressed: () => context.push(Routes.weekPath(week)),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          const DeckIllustration(
            DeckImages.babyWomb,
            width: 92,
            height: 104,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}

class _LinkCard extends StatelessWidget {
  const _LinkCard({
    required this.art,
    required this.tile,
    required this.title,
    required this.body,
    required this.onTap,
  });

  final DeckArt art;
  final TileColors tile;
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return SoftCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsetsDirectional.all(AppSpacing.xs),
            decoration: BoxDecoration(
              color: tile.background,
              borderRadius: BorderRadius.circular(AppSpacing.tileRadius),
            ),
            child: ArtIcon(art, size: 48),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                if (body != title)
                  Text(
                    body,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: semantic.muted,
                    ),
                  ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: semantic.muted),
        ],
      ),
    );
  }
}
