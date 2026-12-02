import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/gen/app_localizations.dart';

class WarningSignsScreen extends StatelessWidget {
  const WarningSignsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(appBar: AppBar(title: Text(l10n.warningSignsTitle)));
  }
}
