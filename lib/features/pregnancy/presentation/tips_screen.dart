import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/review_badge.dart';

/// "Helpful tips for every week", how weeks are counted, and common myths.
class TipsScreen extends ConsumerWidget {
  const TipsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final content = ref.watch(contentProvider);
    final shared = content.shared;

    Widget block(String title, String body) => Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(body, style: theme.textTheme.bodyMedium),
        ],
      ),
    );

    return AppScaffold(
      title: shared.tipsTitle,
      children: [
        ReviewBadge(pending: shared.requiresReview),
        const SizedBox(height: AppSpacing.md),
        block(shared.howCountedTitle, shared.howCounted),
        block(shared.rememberTitle, shared.remember),
        for (final tip in shared.tips) block(tip.title, tip.body),
        Text(content.myths.title, style: theme.textTheme.titleLarge),
        const SizedBox(height: AppSpacing.sm),
        for (final m in content.myths.items)
          Card(
            margin: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
            child: ListTile(
              leading: Icon(
                Icons.lightbulb_outline,
                color: theme.colorScheme.primary,
              ),
              title: Text(l10n.mythLine(m.myth)),
              subtitle: Text(l10n.factLine(m.fact)),
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        block(shared.clinicalNoteTitle, shared.clinicalNote),
      ],
    );
  }
}
