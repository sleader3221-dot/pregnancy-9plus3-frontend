import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/local_date.dart';
import '../l10n/gen/app_localizations.dart';
import '../../domain/pregnancy_dates.dart';

/// Localised date with year, e.g. "Dec 2, 2026".
String formatDate(BuildContext context, LocalDate date) =>
    DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
        .format(date.toDateTime());

String trimesterLabel(AppLocalizations l10n, Trimester t) => switch (t) {
  Trimester.first => l10n.trimester1,
  Trimester.second => l10n.trimester2,
  Trimester.third => l10n.trimester3,
};

String stageLabel(AppLocalizations l10n, String stage) => switch (stage) {
  'early' => l10n.stageEarly,
  'middle' => l10n.stageMiddle,
  _ => l10n.stageLate,
};
