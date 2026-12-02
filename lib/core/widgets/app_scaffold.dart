import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'educational_footer.dart';
import 'warning_widgets.dart';

/// Scaffold for every main screen: the warning-signs action is always in the
/// app bar (rule S2), and content screens end with the footer (rule S8).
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
  });

  final String title;
  final List<Widget> children;
  final List<Widget> actions;
  final bool showFooter;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: leading,
        title: Text(title),
        actions: [...actions, const WarningSignsAction()],
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xxl,
          ),
          children: [...children, if (showFooter) const EducationalFooter()],
        ),
      ),
    );
  }
}
