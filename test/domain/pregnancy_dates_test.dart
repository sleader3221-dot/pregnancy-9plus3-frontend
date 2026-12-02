import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/domain/local_date.dart';
import 'package:pregnancy93/domain/pregnancy_dates.dart';

final _today = LocalDate(2026, 12, 2);

PregnancyStage stageAt(int gaDays) => PregnancyStage.from(
  today: _today,
  eddLmp: _today.addDays(pregnancyLengthDays - gaDays),
);

void main() {
  group('EDD and gestational age', () {
    test('EDD = LMP + 280 days, including leap years', () {
      expect(eddFromLmp(LocalDate(2026, 6, 18)), LocalDate(2027, 3, 25));
      expect(eddFromLmp(LocalDate(2028, 2, 29)), LocalDate(2028, 12, 5));
      expect(eddFromLmp(LocalDate(2027, 6, 1)), LocalDate(2028, 3, 7));
    });

    test('GA = 280 - days to EDD', () {
      final edd = LocalDate(2027, 3, 25);
      expect(gestationalAgeDays(edd, LocalDate(2026, 6, 18)), 0);
      expect(gestationalAgeDays(edd, edd), 280);
    });

    test('LMP on 29 Feb gives week 24 on the right day', () {
      final lmp = LocalDate(2028, 2, 29);
      final s = PregnancyStage.from(
        today: lmp.addDays(23 * 7),
        eddLmp: eddFromLmp(lmp),
      );
      expect((s.gaLabel, s.displayWeek), ('23w 0d', 24));
    });

    test('clinician EDD overrides the LMP (S5)', () {
      final s = PregnancyStage.from(
        today: _today,
        eddLmp: LocalDate(2027, 3, 25),
        eddClinician: LocalDate(2027, 3, 18),
      );
      expect(s.source, EddSource.clinician);
      expect(s.activeEdd, LocalDate(2027, 3, 18));
      expect(s.daysToEdd(_today), _today.daysUntil(LocalDate(2027, 3, 18)));
      final lmpOnly = PregnancyStage.from(
        today: _today,
        eddLmp: LocalDate(2027, 3, 25),
      );
      expect(lmpOnly.source, EddSource.lmp);
      expect(() => PregnancyStage.from(today: _today), throwsArgumentError);
    });

    test('display week and label', () {
      expect((stageAt(0).displayWeek, stageAt(0).gaLabel), (1, '0w 0d'));
      expect(stageAt(6).displayWeek, 1);
      expect(stageAt(7).displayWeek, 2);
      expect(stageAt(161).gaLabel, '23w 0d');
      expect(stageAt(-5).displayWeek, 1, reason: 'clamped for bad dates');
    });
  });

  group('trimester boundaries (by displayed week, PDF headings)', () {
    test('12w6d is week 13 → first', () {
      expect(stageAt(12 * 7 + 6).trimester, Trimester.first);
    });
    test('13w6d and 14w0d → second', () {
      expect(stageAt(13 * 7 + 6).trimester, Trimester.second);
      expect(stageAt(14 * 7).trimester, Trimester.second);
    });
    test('26w6d → second; 27w6d and 28w0d → third', () {
      expect(stageAt(26 * 7 + 6).trimester, Trimester.second);
      expect(stageAt(27 * 7 + 6).trimester, Trimester.third);
      expect(stageAt(28 * 7).trimester, Trimester.third);
    });
  });

  group('content clamp and late pregnancy', () {
    test('weeks 41–42 show week-40 content with a past-due banner', () {
      final s = stageAt(40 * 7);
      expect((s.displayWeek, s.contentWeek, s.pastDueDate), (41, 40, true));
      expect(stageAt(40 * 7 - 1).pastDueDate, isFalse);
      expect(stageAt(40 * 7 - 1).contentWeek, 40);
    });
    test('from 42w 0d a persistent contact card shows', () {
      expect(stageAt(42 * 7 - 1).beyond42Weeks, isFalse);
      expect(stageAt(42 * 7).beyond42Weeks, isTrue);
    });
  });

  test('movement blocks by displayed week (S4)', () {
    expect(movementBlockForWeek(1), MovementBlock.early);
    expect(movementBlockForWeek(19), MovementBlock.early);
    expect(movementBlockForWeek(20), MovementBlock.starting);
    expect(movementBlockForWeek(23), MovementBlock.starting);
    expect(movementBlockForWeek(24), MovementBlock.monitor);
    expect(stageAt(23 * 7).movementBlock, MovementBlock.monitor);
    expect(MovementBlock.monitor.key, 'movement_monitor');
  });

  group('validation', () {
    test('LMP', () {
      expect(validateLmp(_today.addDays(1), _today), DateRejection.inFuture);
      expect(validateLmp(_today, _today), isNull);
      expect(validateLmp(_today.addDays(-308), _today), isNull);
      expect(
        validateLmp(_today.addDays(-309), _today),
        DateRejection.tooLongAgo,
      );
    });
    test('clinician EDD', () {
      expect(validateEdd(_today.addDays(280), _today), isNull);
      expect(
        validateEdd(_today.addDays(281), _today),
        DateRejection.tooFarAhead,
      );
      expect(validateEdd(_today.addDays(-28), _today), isNull);
      expect(
        validateEdd(_today.addDays(-29), _today),
        DateRejection.tooLongAgo,
      );
    });
  });
}
