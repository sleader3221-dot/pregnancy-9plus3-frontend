import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/domain/child_age.dart';
import 'package:pregnancy93/domain/local_date.dart';

void main() {
  final dob = LocalDate(2026, 5, 2);

  ChildAge age(LocalDate today, {int? ga}) =>
      ChildAge.of(dateOfBirth: dob, today: today, gestationDaysAtBirth: ga);

  group('chronological age units', () {
    test('days, weeks, months, years', () {
      expect(age(dob.addDays(5)).chronological.unit, AgeUnit.days);
      final w = age(dob.addDays(20)).chronological;
      expect((w.unit, w.weeks), (AgeUnit.weeks, 2));
      final m = age(LocalDate(2026, 12, 2)).chronological;
      expect((m.unit, m.totalMonths), (AgeUnit.months, 7));
      final y = age(LocalDate(2028, 8, 2)).chronological;
      expect((y.unit, y.years, y.remainderMonths), (AgeUnit.yearsMonths, 2, 3));
    });

    test('whole months respect month ends (clamped to the month end)', () {
      expect(
        wholeMonthsBetween(LocalDate(2026, 1, 31), LocalDate(2026, 2, 27)),
        0,
      );
      expect(
        wholeMonthsBetween(LocalDate(2026, 1, 31), LocalDate(2026, 2, 28)),
        1,
      );
      expect(
        wholeMonthsBetween(LocalDate(2026, 1, 31), LocalDate(2026, 3, 1)),
        1,
      );
      expect(
        wholeMonthsBetween(LocalDate(2026, 3, 1), LocalDate(2026, 1, 1)),
        0,
      );
    });
  });

  group('corrected age (born < 37w0d)', () {
    final today = LocalDate(2026, 12, 2);
    test('born at 32w: 8 weeks correction', () {
      final a = age(today, ga: 32 * 7);
      expect(a.bornPreterm, isTrue);
      expect(a.correctionDays, 56);
      expect(a.developmentalDays, a.chronologicalDays - 56);
      expect(a.corrected, isNotNull);
      expect(a.developmentalMonths, lessThan(a.chronologicalMonths));
    });
    test('born at 34w and 36w6d', () {
      expect(age(today, ga: 34 * 7).correctionDays, 42);
      expect(age(today, ga: 36 * 7 + 6).correctionDays, 22);
    });
    test('37w0d and unknown GA: no correction', () {
      for (final ga in [37 * 7, null]) {
        final a = age(today, ga: ga);
        expect(a.bornPreterm, isFalse);
        expect(a.correctionDays, 0);
        expect(a.corrected, isNull);
        expect(a.developmentalDays, a.chronologicalDays);
        expect(a.developmentalMonths, a.chronologicalMonths);
      }
    });
    test('stops at 24 months chronological age', () {
      expect(age(LocalDate(2028, 5, 1), ga: 32 * 7).usesCorrectedAge, isTrue);
      expect(age(LocalDate(2028, 5, 2), ga: 32 * 7).usesCorrectedAge, isFalse);
    });
  });

  test('journey completes at 36 months', () {
    expect(age(LocalDate(2029, 5, 1)).journeyComplete, isFalse);
    expect(age(LocalDate(2029, 5, 2)).journeyComplete, isTrue);
  });
}
