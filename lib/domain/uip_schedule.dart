/// Immunisation schedule loaded from assets/config/uip_schedule.json.
library;

typedef JsonMap = Map<String, Object?>;

enum DoseTarget { pregnancy, child }

class UipDose {
  const UipDose({
    required this.code,
    required this.labelKey,
    required this.target,
    this.dueAgeDays,
    this.dueAgeMonths,
    this.windowEndDays,
    this.windowEndMonths,
    this.dueGestationDays,
    this.upperAgeLimitDays,
    this.minIntervalDays,
    this.dependsOn,
    this.endemicOnly = false,
    this.condition,
    this.route,
  });

  factory UipDose.fromJson(JsonMap j) => UipDose(
    code: j['code']! as String,
    labelKey: j['labelKey']! as String,
    target: j['target'] == 'pregnancy'
        ? DoseTarget.pregnancy
        : DoseTarget.child,
    dueAgeDays: j['dueAgeDays'] as int?,
    dueAgeMonths: j['dueAgeMonths'] as int?,
    windowEndDays: j['windowEndDays'] as int?,
    windowEndMonths: j['windowEndMonths'] as int?,
    dueGestationDays: j['dueGestationDays'] as int?,
    upperAgeLimitDays: j['upperAgeLimitDays'] as int?,
    minIntervalDays: j['minIntervalDays'] as int?,
    dependsOn: j['dependsOn'] as String?,
    endemicOnly: j['endemicOnly'] == true,
    condition: j['condition'] as String?,
    route: j['route'] as String?,
  );

  final String code;
  final String labelKey;
  final DoseTarget target;

  /// Child doses: due age in days or calendar months from birth.
  final int? dueAgeDays;
  final int? dueAgeMonths;

  /// End of the recommended window; after it the dose is overdue.
  final int? windowEndDays;
  final int? windowEndMonths;

  /// Pregnancy doses: due from this gestational age (days).
  final int? dueGestationDays;
  final int? upperAgeLimitDays;
  final int? minIntervalDays;
  final String? dependsOn;
  final bool endemicOnly;

  /// Pregnancy Td: `no_td_last_3_years` or `td_last_3_years`.
  final String? condition;
  final String? route;
}

class NextStep {
  const NextStep({
    required this.code,
    required this.labelKey,
    required this.ageYears,
  });

  factory NextStep.fromJson(JsonMap j) => NextStep(
    code: j['code']! as String,
    labelKey: j['labelKey']! as String,
    ageYears: j['ageYears']! as int,
  );

  final String code;
  final String labelKey;
  final int ageYears;
}

class UipSchedule {
  const UipSchedule({
    required this.doses,
    required this.nextSteps,
    this.upcomingDays = 14,
    this.trackUntilMonths = 36,
    this.requiresReview = true,
  });

  factory UipSchedule.fromJson(JsonMap j) => UipSchedule(
    doses: (j['doses']! as List<Object?>)
        .cast<JsonMap>()
        .map(UipDose.fromJson)
        .toList(),
    nextSteps: ((j['next_steps'] as List<Object?>?) ?? const [])
        .cast<JsonMap>()
        .map(NextStep.fromJson)
        .toList(),
    upcomingDays: (j['upcoming_days'] as int?) ?? 14,
    trackUntilMonths: (j['track_until_months'] as int?) ?? 36,
    requiresReview: j['requires_clinician_review'] != false,
  );

  final List<UipDose> doses;
  final List<NextStep> nextSteps;
  final int upcomingDays;
  final int trackUntilMonths;
  final bool requiresReview;

  Iterable<UipDose> forTarget(DoseTarget t) =>
      doses.where((d) => d.target == t);

  UipDose? byCode(String code) {
    for (final d in doses) {
      if (d.code == code) return d;
    }
    return null;
  }
}
