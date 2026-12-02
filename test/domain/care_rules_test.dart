import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/domain/bp_thresholds.dart';
import 'package:pregnancy93/domain/uip_schedule.dart';

void main() {
  group('BpThresholds.classify (SPEC 7.5)', () {
    const bp = BpThresholds(
      contactClinicToday: BpLimit(140, 90),
      urgent: BpLimit(160, 110),
      urgentSymptomCodes: ['preg_headache_vision'],
    );

    test('below both limits: no prompt', () {
      expect(bp.classify(139, 89), BpPrompt.none);
    });

    test('systolic or diastolic at the clinic limit', () {
      expect(bp.classify(140, 70), BpPrompt.contactClinicToday);
      expect(bp.classify(120, 90), BpPrompt.contactClinicToday);
      expect(bp.classify(159, 109), BpPrompt.contactClinicToday);
    });

    test('urgent limit opens warning signs', () {
      expect(bp.classify(160, 80), BpPrompt.warningSigns);
      expect(bp.classify(120, 110), BpPrompt.warningSigns);
    });

    test('any reading with a listed symptom opens warning signs', () {
      expect(
        bp.classify(110, 70, symptomCodes: {'preg_headache_vision'}),
        BpPrompt.warningSigns,
      );
      expect(bp.classify(110, 70, symptomCodes: {'nausea'}), BpPrompt.none);
    });
  });

  group('UipSchedule.childDosesByAge', () {
    UipDose child(String code, {int? days, int? months}) => UipDose(
      code: code,
      labelKey: code,
      target: DoseTarget.child,
      dueAgeDays: days,
      dueAgeMonths: months,
    );

    final schedule = UipSchedule(
      doses: [
        const UipDose(
          code: 'td1',
          labelKey: 'td1',
          target: DoseTarget.pregnancy,
          dueGestationDays: 0,
        ),
        child('mr1', months: 9),
        child('bcg', days: 0),
        child('penta1', days: 42),
        child('penta3', days: 98),
        child('fipv1', days: 42),
        child('mr2', months: 16),
        child('undated'),
      ],
      nextSteps: const [],
    );

    test('groups by due age, youngest first, child doses only', () {
      final groups = schedule.childDosesByAge();
      expect(groups.map((g) => (g.days, g.months)).toList(), [
        (0, null),
        (42, null),
        (98, null),
        (null, 9),
        (null, 16),
      ]);
      expect(groups[1].doses.map((d) => d.code), ['penta1', 'fipv1']);
      expect(
        groups.expand((g) => g.doses).map((d) => d.code),
        isNot(contains('td1')),
      );
      expect(
        groups.expand((g) => g.doses).map((d) => d.code),
        isNot(contains('undated')),
      );
    });

    test('approxDays orders months after days', () {
      expect(
        const UipAgeGroup(months: 9, doses: []).approxDays,
        greaterThan(const UipAgeGroup(days: 98, doses: []).approxDays),
      );
    });
  });
}
