/// Pregnancy date rules (SPEC 7.1). Pure functions; `today` is always passed in.
library;

import 'local_date.dart';

/// Which EDD is in use (rule S5: clinician-confirmed wins).
enum EddSource { lmp, clinician }

enum Trimester { first, second, third }

/// Shared movement block shown for the displayed week (rule S4).
enum MovementBlock {
  early('movement_early'),
  starting('movement_starting'),
  monitor('movement_monitor');

  const MovementBlock(this.key);
  final String key;
}

const pregnancyLengthDays = 280;

/// LMP and EDD may be at most 44 weeks back from today.
const maxGestationDays = 44 * 7;

LocalDate eddFromLmp(LocalDate lmp) => lmp.addDays(pregnancyLengthDays);

/// Why an entered date was rejected.
enum DateRejection { inFuture, tooLongAgo, tooFarAhead }

/// Validates an LMP: not in the future and not more than 44 weeks ago.
DateRejection? validateLmp(LocalDate lmp, LocalDate today) {
  if (lmp.isAfter(today)) return DateRejection.inFuture;
  if (lmp.daysUntil(today) > maxGestationDays) {
    return DateRejection.tooLongAgo;
  }
  return null;
}

/// Validates a clinician EDD with the same 0–44 week gestation window.
DateRejection? validateEdd(LocalDate edd, LocalDate today) {
  final ga = gestationalAgeDays(edd, today);
  if (ga < 0) return DateRejection.tooFarAhead;
  if (ga > maxGestationDays) return DateRejection.tooLongAgo;
  return null;
}

/// `280 - (activeEdd - today)` in whole days.
int gestationalAgeDays(LocalDate activeEdd, LocalDate today) =>
    pregnancyLengthDays - today.daysUntil(activeEdd);

/// Weeks 1–13 → first, 14–27 → second, 28+ → third (by displayed week,
/// matching the PDF headings).
Trimester trimesterForWeek(int displayWeek) {
  if (displayWeek <= 13) return Trimester.first;
  if (displayWeek <= 27) return Trimester.second;
  return Trimester.third;
}

MovementBlock movementBlockForWeek(int displayWeek) {
  if (displayWeek <= 19) return MovementBlock.early;
  if (displayWeek <= 23) return MovementBlock.starting;
  return MovementBlock.monitor;
}

/// Everything the UI needs about the current pregnancy stage.
class PregnancyStage {
  PregnancyStage._({
    required this.activeEdd,
    required this.source,
    required this.gaDays,
  });

  factory PregnancyStage.from({
    required LocalDate today,
    LocalDate? eddLmp,
    LocalDate? eddClinician,
  }) {
    final edd = eddClinician ?? eddLmp;
    if (edd == null) {
      throw ArgumentError('An LMP-based or clinician EDD is required');
    }
    return PregnancyStage._(
      activeEdd: edd,
      source: eddClinician != null ? EddSource.clinician : EddSource.lmp,
      gaDays: gestationalAgeDays(edd, today),
    );
  }

  final LocalDate activeEdd;
  final EddSource source;

  /// Gestational age in days (may be negative for a bad date; clamp in UI).
  final int gaDays;

  int get weeks => gaDays ~/ 7;
  int get days => gaDays % 7;

  /// "{w}w {d}d"
  String get gaLabel => '${weeks}w ${days}d';

  /// Week shown to the user: completed weeks + 1 (days 0–6 = "Week 1").
  int get displayWeek => (weeks + 1).clamp(1, 1000);

  /// Week whose content is shown: clamped to 1–40.
  int get contentWeek => displayWeek.clamp(1, 40);

  Trimester get trimester => trimesterForWeek(displayWeek);

  MovementBlock get movementBlock => movementBlockForWeek(displayWeek);

  /// Week 41 or later: show "past due date — follow your hospital's plan".
  bool get pastDueDate => gaDays >= pregnancyLengthDays;

  /// From 42w 0d: show a persistent "Contact your maternity unit" card.
  bool get beyond42Weeks => gaDays >= 42 * 7;

  /// Days until the active EDD (negative once it has passed).
  int daysToEdd(LocalDate today) => today.daysUntil(activeEdd);
}
