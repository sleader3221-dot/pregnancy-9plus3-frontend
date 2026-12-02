import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/state/app_state.dart';

/// Visit types the user can pick. Schedule codes (anc_schedule.json) are
/// also valid types and are labelled from content.
const visitTypes = ['anc', 'pnc', 'test', 'scan', 'other'];

String visitTypeLabel(BuildContext context, WidgetRef ref, String type) {
  final l10n = AppLocalizations.of(context);
  return switch (type) {
    'anc' => l10n.visitTypeAnc,
    'pnc' => l10n.visitTypePnc,
    'test' => l10n.visitTypeTest,
    'scan' => l10n.visitTypeScan,
    'other' => l10n.visitTypeOther,
    _ => ref.read(contentProvider).vaccines.label('anc_$type'),
  };
}
