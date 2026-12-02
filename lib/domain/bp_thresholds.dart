/// Blood-pressure prompt thresholds from assets/config/bp_thresholds.json.
library;

class BpLimit {
  const BpLimit(this.systolic, this.diastolic);

  factory BpLimit.fromJson(Map<String, Object?> j) =>
      BpLimit(j['systolic_at_least']! as int, j['diastolic_at_least']! as int);

  final int systolic;
  final int diastolic;

  bool reachedBy(int sys, int dia) => sys >= systolic || dia >= diastolic;
}

class BpThresholds {
  const BpThresholds({
    required this.contactClinicToday,
    required this.urgent,
    required this.urgentSymptomCodes,
    this.requiresReview = true,
  });

  factory BpThresholds.fromJson(Map<String, Object?> j) => BpThresholds(
    contactClinicToday: BpLimit.fromJson(
      j['contact_clinic_today']! as Map<String, Object?>,
    ),
    urgent: BpLimit.fromJson(j['urgent']! as Map<String, Object?>),
    urgentSymptomCodes:
        ((j['urgent_with_symptom_codes'] as List<Object?>?) ?? const [])
            .cast<String>(),
    requiresReview: j['requires_clinician_review'] != false,
  );

  final BpLimit contactClinicToday;
  final BpLimit urgent;
  final List<String> urgentSymptomCodes;
  final bool requiresReview;

  /// SPEC 7.5: the urgent limit, or any reading together with a listed
  /// symptom, opens the warning-sign screen; the lower limit prompts
  /// "Contact your clinic today". Below both, the app says nothing about the
  /// value (rule S1: never "normal").
  BpPrompt classify(
    int systolic,
    int diastolic, {
    Set<String> symptomCodes = const {},
  }) {
    if (urgent.reachedBy(systolic, diastolic) ||
        urgentSymptomCodes.any(symptomCodes.contains)) {
      return BpPrompt.warningSigns;
    }
    if (contactClinicToday.reachedBy(systolic, diastolic)) {
      return BpPrompt.contactClinicToday;
    }
    return BpPrompt.none;
  }
}

/// What the app shows after a BP reading is saved.
enum BpPrompt { none, contactClinicToday, warningSigns }
