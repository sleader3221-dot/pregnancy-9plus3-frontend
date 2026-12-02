import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/gen/app_localizations.dart';
import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';

/// The mock-ups' bottom navigation: Home · Journey · Log · Baby · More, with
/// the raised rose "Log" button in the centre (slide 19).
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static Key navKey(int index) => Key('nav-$index');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: AppNavBar(
        index: shell.currentIndex,
        onSelected: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
      ),
    );
  }
}

class AppNavBar extends StatelessWidget {
  const AppNavBar({super.key, required this.index, required this.onSelected});

  final int index;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final items = [
      (Icons.home_outlined, Icons.home_rounded, l10n.navHome),
      (
        Icons.calendar_month_outlined,
        Icons.calendar_month_rounded,
        l10n.navJourney,
      ),
      (Icons.edit_rounded, Icons.edit_rounded, l10n.navLog),
      (Icons.child_care_outlined, Icons.child_care_rounded, l10n.navBaby),
      (Icons.more_horiz_rounded, Icons.more_horiz_rounded, l10n.navMore),
    ];
    return Container(
      decoration: BoxDecoration(
        color: semantic.cardSurface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSpacing.heroRadius),
        ),
        boxShadow: [
          BoxShadow(
            color: semantic.shadow,
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppSpacing.navHeight,
          child: Row(
            children: [
              for (final (i, (icon, activeIcon, label)) in items.indexed)
                Expanded(
                  child: _NavItem(
                    key: AppShell.navKey(i),
                    icon: i == index ? activeIcon : icon,
                    label: label,
                    selected: i == index,
                    raised: i == 2,
                    onTap: () => onSelected(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.raised,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool raised;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final semantic = SemanticColors.of(context);
    final theme = Theme.of(context);
    final color = selected ? semantic.brandOnTint : semantic.muted;
    final iconWidget = raised
        ? Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [semantic.brand, semantic.heroGradient.first],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: semantic.shadow,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: semantic.onHero, size: 22),
          )
        : Icon(icon, color: color, size: 26);
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        containedInkWell: true,
        highlightShape: BoxShape.rectangle,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconWidget,
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            AnimatedContainer(
              duration: AppSpacing.motion,
              margin: const EdgeInsetsDirectional.only(top: 2),
              height: 3,
              width: selected && !raised ? 22 : 0,
              decoration: BoxDecoration(
                color: semantic.brand,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
