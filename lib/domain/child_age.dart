/// Child age rules (SPEC 7.2). Pure functions; `today` is always passed in.
library;

import 'local_date.dart';

/// Term threshold: corrected age applies below 37w 0d.
const termGestationDays = 37 * 7;

/// Corrected age is used only until 24 months chronological age.
const correctedAgeUntilMonths = 24;

/// The 3-year care journey ends at 36 months.
const journeyEndMonths = 36;

enum AgeUnit { days, weeks, months, yearsMonths }

/// An age expressed in the most useful unit for display.
class AgeBreakdown {
  const AgeBreakdown({
    required this.totalDays,
    required this.totalMonths,
    required this.unit,
  });

  /// Builds an age from [totalDays] measured from [from].
  factory AgeBreakdown.between(LocalDate from, LocalDate to) {
    final days = from.daysUntil(to);
    final months = wholeMonthsBetween(from, to);
    final AgeUnit unit;
    if (days < 14) {
      unit = AgeUnit.days;
    } else if (months < 2) {
      unit = AgeUnit.weeks;
    } else if (months < 24) {
      unit = AgeUnit.months;
    } else {
      unit = AgeUnit.yearsMonths;
    }
    return AgeBreakdown(totalDays: days, totalMonths: months, unit: unit);
  }

  final int totalDays;
  final int totalMonths;
  final AgeUnit unit;

  int get weeks => totalDays ~/ 7;
  int get years => totalMonths ~/ 12;
  int get remainderMonths => totalMonths % 12;
}

/// Whole calendar months from [from] to [to] (0 if [to] is earlier).
int wholeMonthsBetween(LocalDate from, LocalDate to) {
  if (to.isBefore(from)) return 0;
  var months = (to.year - from.year) * 12 + (to.month - from.month);
  if (from.addMonths(months).isAfter(to)) months--;
  return months;
}

/// Chronological and (for preterm babies) corrected age.
class ChildAge {
  ChildAge._({
    required this.dateOfBirth,
    required this.today,
    required this.gestationDaysAtBirth,
  });

  factory ChildAge.of({
    required LocalDate dateOfBirth,
    required LocalDate today,
    int? gestationDaysAtBirth,
  }) => ChildAge._(
    dateOfBirth: dateOfBirth,
    today: today,
    gestationDaysAtBirth: gestationDaysAtBirth,
  );

  final LocalDate dateOfBirth;
  final LocalDate today;
  final int? gestationDaysAtBirth;

  int get chronologicalDays => dateOfBirth.daysUntil(today);

  int get chronologicalMonths => wholeMonthsBetween(dateOfBirth, today);

  AgeBreakdown get chronological => AgeBreakdown.between(dateOfBirth, today);

  bool get bornPreterm =>
      gestationDaysAtBirth != null && gestationDaysAtBirth! < termGestationDays;

  /// Days to subtract for corrected age: 280 - GA at birth.
  int get correctionDays => bornPreterm ? 280 - gestationDaysAtBirth! : 0;

  /// Corrected age applies only to preterm babies under 24 months
  /// chronological age, and only for growth and milestones.
  bool get usesCorrectedAge =>
      bornPreterm && chronologicalMonths < correctedAgeUntilMonths;

  /// Corrected age, or null when it does not apply.
  AgeBreakdown? get corrected => usesCorrectedAge
      ? AgeBreakdown.between(dateOfBirth.addDays(correctionDays), today)
      : null;

  /// Age in days for growth charts and milestones (corrected when it applies).
  int get developmentalDays =>
      usesCorrectedAge ? chronologicalDays - correctionDays : chronologicalDays;

  /// Age in months for milestones (corrected when it applies).
  int get developmentalMonths => usesCorrectedAge
      ? wholeMonthsBetween(dateOfBirth.addDays(correctionDays), today)
      : chronologicalMonths;

  /// 3rd birthday reached: summary and read-only history mode.
  bool get journeyComplete => chronologicalMonths >= journeyEndMonths;
}
