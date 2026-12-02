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

/// The "Red flag alert" card on Home (mock-up slide 19, deck slide 12):
/// red "!" badge, the urgent-signs summary and a "Get help" button.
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
          side: BorderSide(
            color: semantic.danger.withValues(alpha: 0.55),
            width: 1.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => openWarningSigns(context),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: semantic.danger,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.priority_high_rounded,
                        color: semantic.onDanger,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.warningSignsTitle,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: semantic.onDangerContainer,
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
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: semantic.danger,
                      foregroundColor: semantic.onDanger,
                    ),
                    onPressed: () => openWarningSigns(context),
                    icon: const Icon(Icons.emergency_rounded),
                    label: Text(l10n.getHelp),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
