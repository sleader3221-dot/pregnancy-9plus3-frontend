import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/gen/app_localizations.dart';
import '../router/routes.dart';
import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';

/// Marks a subtree that is allowed to use the danger colour.
///
/// A test walks the widget tree and fails if the danger colour appears
/// anywhere outside a [WarningSurface].
class WarningSurface extends StatelessWidget {
  const WarningSurface({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// Opens the warning-signs screen with no transition (rule S2).
void openWarningSigns(BuildContext context) =>
    context.push(Routes.warningSigns);

/// App-bar entry to warning signs, present on every main screen (rule S2).
class WarningSignsAction extends StatelessWidget {
  const WarningSignsAction({super.key});

  static const buttonKey = Key('warning-signs-action');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    return WarningSurface(
      child: Padding(
        padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
        child: IconButton(
          key: buttonKey,
          tooltip: l10n.warningSignsTitle,
          style: IconButton.styleFrom(
            backgroundColor: semantic.dangerContainer,
          ),
          icon: Icon(Icons.emergency, color: semantic.danger),
          onPressed: () => openWarningSigns(context),
        ),
      ),
    );
  }
}

/// The red warning-signs card at the bottom of Home (deck slide 6/12).
class WarningSignsEntryCard extends StatelessWidget {
  const WarningSignsEntryCard({super.key});

  static const cardKey = Key('warning-signs-card');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    return WarningSurface(
      child: Material(
        key: cardKey,
        color: semantic.dangerContainer,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(
            Radius.circular(AppSpacing.cardRadius),
          ),
          side: BorderSide(color: semantic.danger, width: 2),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => openWarningSigns(context),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
            child: Row(
              children: [
                Icon(Icons.emergency, color: semantic.danger, size: 32),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.warningSignsTitle.toUpperCase(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: semantic.danger,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.warningSignsCardBody,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: semantic.onDangerContainer,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: semantic.onDangerContainer),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
