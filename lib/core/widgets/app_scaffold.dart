import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'decor.dart';
import 'educational_footer.dart';
import 'warning_widgets.dart';

/// Scaffold for every main screen: the warning-signs action is always in the
/// header (rule S2), and content screens end with the footer (rule S8).
///
/// With [header], the screen uses the mock-ups' large greeting header
/// instead of an app bar (tab roots: Home, Journey, Log, Baby, More).
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.title,
    required this.children,
    this.actions = const [],
    this.showFooter = true,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.leading,
    this.header,
  });

  final String title;
  final List<Widget> children;
  final List<Widget> actions;
  final bool showFooter;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? leading;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final list = ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg + AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.lg + AppSpacing.xs,
        AppSpacing.xxl,
      ),
      children: [
        if (header != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.lg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: header!),
                ...actions,
                const WarningSignsAction(),
              ],
            ),
          ),
        ...children,
        if (showFooter) const EducationalFooter(),
      ],
    );
    return Scaffold(
      appBar: header != null
          ? null
          : AppBar(
              leading: leading,
              title: Text(title),
              actions: [...actions, const WarningSignsAction()],
            ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      body: DecorBackground(child: SafeArea(child: list)),
    );
  }
}
