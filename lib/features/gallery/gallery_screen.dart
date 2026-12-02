import 'package:material_ui/material_ui.dart';

import '../../core/l10n/gen/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/semantic_colors.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/review_badge.dart';
import '../../core/widgets/status_pill.dart';
import '../../core/widgets/tint_card.dart';
import '../../core/widgets/warning_widgets.dart';

/// Debug/demo screen that shows every shared component with the deck tokens.
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    const gap = SizedBox(height: AppSpacing.md);
    return AppScaffold(
      title: l10n.galleryTitle,
      children: [
        Text(l10n.sampleTitle, style: theme.textTheme.headlineSmall),
        Text(l10n.sampleBody, style: theme.textTheme.bodyMedium),
        gap,
        for (final (label, color) in [
          (l10n.stagePregnancyLabel, semantic.stagePregnancy),
          (l10n.stageBirthLabel, semantic.stageBirth),
          (l10n.stageInfantLabel, semantic.stageInfant),
          (l10n.stageToddlerLabel, semantic.stageToddler),
        ]) ...[
          TintCard(
            overline: l10n.sampleOverline,
            title: label,
            body: l10n.sampleBody,
            color: color,
            onTap: () {},
          ),
          gap,
        ],
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            StatusPill(
              icon: Icons.check_circle,
              label: l10n.statusGiven,
              background: theme.colorScheme.primaryContainer,
              foreground: semantic.onStage,
            ),
            StatusPill(
              icon: Icons.event,
              label: l10n.statusDue,
              background: theme.colorScheme.secondaryContainer,
              foreground: semantic.onStage,
            ),
            StatusPill(
              icon: Icons.warning_amber,
              label: l10n.statusOverdue,
              background: semantic.caution,
              foreground: semantic.onCaution,
            ),
            StatusPill(
              icon: Icons.schedule,
              label: l10n.statusUpcoming,
              background: theme.colorScheme.tertiaryContainer,
              foreground: semantic.onStage,
            ),
          ],
        ),
        gap,
        const ReviewBadge(pending: true, forceVisible: true),
        gap,
        FilledButton(onPressed: () {}, child: Text(l10n.primaryAction)),
        gap,
        OutlinedButton(onPressed: () {}, child: Text(l10n.secondaryAction)),
        gap,
        const WarningSignsEntryCard(),
      ],
    );
  }
}
