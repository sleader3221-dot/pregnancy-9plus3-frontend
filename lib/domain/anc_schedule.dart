/// Common antenatal check timings from assets/config/anc_schedule.json.
library;

class AncScheduleItem {
  const AncScheduleItem({
    required this.code,
    required this.labelKey,
    required this.startGestationDays,
    required this.endGestationDays,
  });

  factory AncScheduleItem.fromJson(Map<String, Object?> j) => AncScheduleItem(
    code: j['code']! as String,
    labelKey: j['labelKey']! as String,
    startGestationDays: j['startGestationDays']! as int,
    endGestationDays: j['endGestationDays']! as int,
  );

  final String code;
  final String labelKey;
  final int startGestationDays;
  final int endGestationDays;
}

class AncSchedule {
  const AncSchedule({required this.items, this.requiresReview = true});

  factory AncSchedule.fromJson(Map<String, Object?> j) => AncSchedule(
    items: ((j['items'] as List<Object?>?) ?? const [])
        .cast<Map<String, Object?>>()
        .map(AncScheduleItem.fromJson)
        .toList(),
    requiresReview: j['requires_clinician_review'] != false,
  );

  final List<AncScheduleItem> items;
  final bool requiresReview;
}
