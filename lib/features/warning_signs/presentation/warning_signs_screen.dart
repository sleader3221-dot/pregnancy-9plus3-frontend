import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/content/content_models.dart';
import '../../../core/content/content_repository.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/educational_footer.dart';
import '../../../core/widgets/phone_caller.dart';
import '../../../core/widgets/review_badge.dart';
import '../../../core/widgets/warning_widgets.dart';
import '../../settings/presentation/emergency_contact_dialog.dart';

/// Rules S2/S3/S4: opens instantly and offline from every main screen and
/// the lock screen. Everything it needs is preloaded at start-up.
class WarningSignsScreen extends ConsumerStatefulWidget {
  const WarningSignsScreen({super.key, this.initialList});

  final WarningListKind? initialList;

  static const callEmergencyKey = Key('call-emergency');

  @override
  ConsumerState<WarningSignsScreen> createState() => _WarningSignsState();
}

class _WarningSignsState extends ConsumerState<WarningSignsScreen> {
  WarningListKind? _selected;

  WarningListKind _defaultList() {
    if (widget.initialList != null) return widget.initialList!;
    if (ref.read(pregnancyStageProvider) != null) {
      return WarningListKind.pregnancy;
    }
    final children = ref.read(childrenProvider).value ?? const [];
    return children.isEmpty
        ? WarningListKind.pregnancy
        : WarningListKind.newbornChild;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final content = ref.watch(contentProvider);
    final config = ref.watch(contentCatalogProvider).config.emergency;
    final stage = ref.watch(pregnancyStageProvider);
    final kind = _selected ?? _defaultList();
    final list = content.warnings[kind];
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);

    return WarningSurface(
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.warningSignsTitle),
          backgroundColor: semantic.dangerContainer,
          foregroundColor: semantic.onDangerContainer,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
            children: [
              _DoNotWaitBanner(emergencyNumber: config.emergencyNumber),
              const SizedBox(height: AppSpacing.lg),
              const _ContactButtons(),
              const SizedBox(height: AppSpacing.xl),
              SegmentedButton<WarningListKind>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: WarningListKind.pregnancy,
                    label: Text(l10n.warningListPregnancy),
                  ),
                  ButtonSegment(
                    value: WarningListKind.postnatalMother,
                    label: Text(l10n.warningListPostnatal),
                  ),
                  ButtonSegment(
                    value: WarningListKind.newbornChild,
                    label: Text(l10n.warningListNewborn),
                  ),
                ],
                selected: {kind},
                onSelectionChanged: (s) => setState(() => _selected = s.first),
              ),
              const SizedBox(height: AppSpacing.lg),
              Container(
                padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: semantic.dangerContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.heroRadius),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      list.title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: semantic.danger,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    ReviewBadge(pending: list.requiresReview),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      list.intro,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: semantic.onDangerContainer,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    for (final item in list.items) _WarningItemTile(item: item),
                  ],
                ),
              ),
              if (kind == WarningListKind.pregnancy &&
                  stage != null &&
                  stage.displayWeek >= 24) ...[
                const SizedBox(height: AppSpacing.md),
                _NoticeCard(icon: Icons.child_care, text: l10n.movementAlert),
              ],
              if (list.items.any((i) => i.mentalHealth)) ...[
                const SizedBox(height: AppSpacing.md),
                _NoticeCard(
                  icon: Icons.support_agent,
                  text: l10n.mentalHealthHelp,
                  number: config.mentalHealthHelpline ?? config.emergencyNumber,
                  helpline: config.mentalHealthHelpline != null,
                ),
              ],
              if (kind == WarningListKind.pregnancy) ...[
                const SizedBox(height: AppSpacing.xl),
                Text(
                  content.shared.labourSignsTitle,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  content.shared.labourSigns,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
              const EducationalFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

class _DoNotWaitBanner extends ConsumerWidget {
  const _DoNotWaitBanner({required this.emergencyNumber});

  final String emergencyNumber;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: semantic.urgentSurface,
        borderRadius: BorderRadius.circular(AppSpacing.heroRadius),
        boxShadow: [
          BoxShadow(
            color: semantic.shadow,
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.emergency, color: semantic.onHero),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  l10n.doNotWaitTitle.toUpperCase(),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: semantic.onHero,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.doNotWaitBody,
            style: theme.textTheme.bodyLarge?.copyWith(color: semantic.onHero),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.supportNotDiagnosis,
            style: theme.textTheme.titleSmall?.copyWith(color: semantic.gold),
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton.icon(
            key: WarningSignsScreen.callEmergencyKey,
            style: FilledButton.styleFrom(
              backgroundColor: semantic.danger,
              foregroundColor: semantic.onDanger,
            ),
            icon: const Icon(Icons.call_rounded),
            label: Text(l10n.callEmergency(emergencyNumber)),
            onPressed: () => callNumber(context, ref, emergencyNumber),
          ),
        ],
      ),
    );
  }
}

/// Dials [number]; shows a message if no dialer is available.
Future<void> callNumber(
  BuildContext context,
  WidgetRef ref,
  String number,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final failed = AppLocalizations.of(context).callFailed;
  final ok = await ref.read(phoneCallerProvider).call(number);
  if (!ok) messenger.showSnackBar(SnackBar(content: Text('$failed $number')));
}

class _ContactButtons extends ConsumerWidget {
  const _ContactButtons();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final contacts = ref.watch(emergencyContactsProvider).value ?? const [];
    final semantic = SemanticColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (contacts.isNotEmpty) ...[
          Text(
            l10n.yourContacts,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        for (final c in contacts) ...[
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: semantic.danger,
              side: BorderSide(color: semantic.danger),
            ),
            icon: const Icon(Icons.call),
            label: Text(l10n.callContact('${c.label} · ${c.phone}')),
            onPressed: () => callNumber(context, ref, c.phone),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        TextButton.icon(
          icon: const Icon(Icons.person_add_alt),
          label: Text(l10n.addEmergencyContact),
          onPressed: () => showEmergencyContactDialog(context),
        ),
      ],
    );
  }
}

class _WarningItemTile extends StatelessWidget {
  const _WarningItemTile({required this.item});

  final WarningItem item;

  @override
  Widget build(BuildContext context) {
    final semantic = SemanticColors.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_rounded, color: semantic.danger),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              item.text,
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: semantic.onDangerContainer),
            ),
          ),
        ],
      ),
    );
  }
}

class _NoticeCard extends ConsumerWidget {
  const _NoticeCard({
    required this.icon,
    required this.text,
    this.number,
    this.helpline = false,
  });

  final IconData icon;
  final String text;
  final String? number;
  final bool helpline;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: semantic.dangerContainer,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: semantic.danger, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: semantic.danger),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  text,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: semantic.onDangerContainer,
                  ),
                ),
              ),
            ],
          ),
          if (number != null) ...[
            const SizedBox(height: AppSpacing.sm),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: semantic.danger,
                foregroundColor: semantic.onDanger,
              ),
              icon: const Icon(Icons.call),
              label: Text(
                helpline
                    ? l10n.callHelpline(number!)
                    : l10n.callEmergency(number!),
              ),
              onPressed: () => callNumber(context, ref, number!),
            ),
          ],
        ],
      ),
    );
  }
}
