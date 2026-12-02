import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/build_config.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/providers.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/deck_art.dart';
import '../../../core/widgets/format.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../core/widgets/warning_widgets.dart';
import '../../warning_signs/presentation/warning_signs_screen.dart';
import '../../wellness/data/health_repository.dart';
import '../../wellness/presentation/wellness_controller.dart';
import 'emergency_contact_dialog.dart';

final medicalHistoryProvider = FutureProvider<MedicalHistoryRow?>(
  (ref) => ref.watch(profileRepositoryProvider).medicalHistory(),
);

/// More tab: profile header, stats, health background (as reported), care
/// team and links (mock-ups "My Profile" / "Priya Sharma", slides 2 and 19).
class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return AppScaffold(
      title: l10n.profileTitle,
      header: Text(l10n.profileTitle, style: theme.textTheme.headlineSmall),
      children: [
        const _ProfileHeader(),
        cardGap,
        const _StatsRow(),
        SectionHeader(title: l10n.healthBackground),
        const _HealthBackground(),
        SectionHeader(title: l10n.careTeam),
        const _CareTeam(),
        SectionHeader(title: l10n.moreSection),
        const _Links(),
      ],
    );
  }
}

class _ProfileHeader extends ConsumerWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final profile = ref.watch(profileProvider).value;
    final stage = ref.watch(pregnancyStageProvider);
    final name = profile?.displayName ?? '';
    return SoftCard(
      radius: AppSpacing.heroRadius,
      gradient: LinearGradient(
        begin: AlignmentDirectional.topStart,
        end: AlignmentDirectional.bottomEnd,
        colors: semantic.profileGradient,
      ),
      padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: semantic.cardSurface,
              shape: BoxShape.circle,
              border: Border.all(color: semantic.pink.background, width: 4),
            ),
            alignment: Alignment.center,
            child: ExcludeSemantics(
              child: Text(
                name.isEmpty ? '' : name.characters.first.toUpperCase(),
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: semantic.brandOnTint,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: semantic.onHero,
                  ),
                ),
                if (stage != null) ...[
                  Row(
                    children: [
                      Text(
                        l10n.momToBe,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: semantic.onHero,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      ExcludeSemantics(
                        child: Icon(
                          Icons.favorite_rounded,
                          size: 16,
                          color: semantic.onHero,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    l10n.dueDate(formatDate(context, stage.activeEdd)),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: semantic.onHero,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends ConsumerWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final stage = ref.watch(pregnancyStageProvider);
    final today = ref.watch(todayProvider);
    final entries = ref.watch(latestMeasurementsProvider).value ?? const [];
    final weight = entries
        .where((e) => e.type == HealthEntryType.weight)
        .firstOrNull
        ?.number('kg');
    String dash(Object? v) => v == null ? '—' : '$v';
    final stats = [
      (DeckArt.baby, dash(stage?.displayWeek), l10n.statWeeks),
      (
        DeckArt.heart,
        weight == null
            ? '—'
            : l10n.weightKg(weight.toStringAsFixed(weight % 1 == 0 ? 0 : 1)),
        l10n.statWeight,
      ),
      (
        DeckArt.calendar,
        dash(
          stage == null || stage.pastDueDate
              ? null
              : today.daysUntil(stage.activeEdd),
        ),
        l10n.statDaysToGo,
      ),
    ];
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, (art, value, label)) in stats.indexed) ...[
            if (i > 0) const SizedBox(width: AppSpacing.md),
            Expanded(
              child: SoftCard(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.md,
                ),
                radius: AppSpacing.tileRadius,
                child: Column(
                  children: [
                    ArtIcon(art, size: 40),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      value,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: semantic.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HealthBackground extends ConsumerWidget {
  const _HealthBackground();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final history = ref.watch(medicalHistoryProvider).value;
    final items = [
      (l10n.historyConditions, history?.conditions),
      (l10n.historyAllergies, history?.allergies),
      (l10n.historyMedicines, history?.reportedMedicines),
      (l10n.historyComplications, history?.previousComplications),
    ].where((e) => e.$2 != null && e.$2!.trim().isNotEmpty).toList();
    Widget chip(String text) => Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: semantic.pink.background,
        borderRadius: BorderRadius.circular(AppSpacing.lg),
      ),
      child: Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(color: semantic.onStage),
      ),
    );
    return SoftCard(
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: items.isEmpty
              ? [chip(l10n.nothingRecorded)]
              : [for (final (label, value) in items) chip('$label: $value')],
        ),
      ),
    );
  }
}

class _CareTeam extends ConsumerWidget {
  const _CareTeam();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final contacts = ref.watch(emergencyContactsProvider).value ?? const [];
    final tiles = [semantic.teal, semantic.pink, semantic.sky];
    return SoftCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (contacts.isEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
              child: Text(
                l10n.careTeamEmpty,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: semantic.muted,
                ),
              ),
            ),
          for (final (i, c) in contacts.indexed)
            ListTile(
              leading: IconBubble(
                icon: c.isPrimary ? Icons.star_rounded : Icons.person_rounded,
                tile: tiles[i % tiles.length],
                size: 44,
              ),
              title: Text(c.label),
              subtitle: Text(c.phone),
              trailing: IconButton.filledTonal(
                tooltip: l10n.callContact(c.label),
                icon: const Icon(Icons.call_rounded),
                onPressed: () => callNumber(context, ref, c.phone),
              ),
            ),
          TextButton.icon(
            icon: const Icon(Icons.person_add_alt_rounded),
            label: Text(l10n.addEmergencyContact),
            onPressed: () => showEmergencyContactDialog(context),
          ),
        ],
      ),
    );
  }
}

class _Links extends StatelessWidget {
  const _Links();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final links = [
      (Icons.event_note_rounded, semantic.sky, l10n.ancTitle, Routes.anc),
      (
        Icons.notifications_active_rounded,
        semantic.pink,
        l10n.remindersTitle,
        Routes.reminders,
      ),
      (
        Icons.tips_and_updates_rounded,
        semantic.mint,
        l10n.tipsForEveryWeek,
        Routes.tips,
      ),
      (
        Icons.translate_rounded,
        semantic.lavender,
        '${l10n.languageSetting} · ${l10n.settingsTitle}',
        Routes.settings,
      ),
      if (BuildConfig.showReviewBadges)
        (
          Icons.palette_rounded,
          semantic.butter,
          l10n.galleryTitle,
          Routes.gallery,
        ),
    ];
    return SoftCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
      child: Column(
        children: [
          for (final (icon, tile, label, route) in links)
            ListTile(
              leading: IconBubble(icon: icon, tile: tile, size: 40),
              title: Text(label),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: semantic.muted,
              ),
              onTap: () => context.push(route),
            ),
          WarningSurface(
            child: ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: semantic.dangerContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.emergency_rounded, color: semantic.danger),
              ),
              title: Text(l10n.warningSignsTitle),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: semantic.muted,
              ),
              onTap: () => openWarningSigns(context),
            ),
          ),
        ],
      ),
    );
  }
}
