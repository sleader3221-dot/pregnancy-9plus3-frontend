import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/app_database.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/tint_card.dart';
import '../../../domain/child_age.dart';

/// Localised age text in the most useful unit.
String ageLabel(AppLocalizations l10n, AgeBreakdown age) {
  final days = age.totalDays < 0 ? 0 : age.totalDays;
  return switch (age.unit) {
    AgeUnit.days => l10n.ageDays(days),
    AgeUnit.weeks => l10n.ageWeeks(days ~/ 7),
    AgeUnit.months => l10n.ageMonths(age.totalMonths),
    AgeUnit.yearsMonths =>
      l10n.ageYearsMonths(age.years, age.remainderMonths).trim(),
  };
}

ChildAge childAgeOf(WidgetRef ref, ChildRow child) => ChildAge.of(
  dateOfBirth: child.dateOfBirth,
  today: ref.watch(todayProvider),
  gestationDaysAtBirth: child.gestationalAgeDaysAtBirth,
);

/// "Aarav · 7 months" (deck slide 6), with corrected age when it applies.
class ChildStageCard extends ConsumerWidget {
  const ChildStageCard({super.key, required this.child});

  final ChildRow child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    final age = childAgeOf(ref, child);
    final corrected = age.corrected;
    final lines = [
      if (corrected != null) l10n.correctedAge(ageLabel(l10n, corrected)),
      if (age.journeyComplete) l10n.journeyComplete,
    ];
    return TintCard(
      overline: l10n.childJourney,
      title: l10n.childStageTitle(
        child.name,
        ageLabel(l10n, age.chronological),
      ),
      body: lines.isEmpty ? null : lines.join('\n'),
      color: age.chronologicalMonths < 12
          ? semantic.stageInfant
          : semantic.stageToddler,
      icon: Icons.child_care,
      onTap: () => context.push(Routes.child),
    );
  }
}
