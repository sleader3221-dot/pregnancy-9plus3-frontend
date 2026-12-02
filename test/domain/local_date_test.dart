import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/core/clock/clock.dart';
import 'package:pregnancy93/domain/local_date.dart';

void main() {
  group('LocalDate', () {
    test('counts days across a leap day', () {
      expect(LocalDate(2028, 2, 28).daysUntil(LocalDate(2028, 3, 1)), 2);
      expect(LocalDate(2027, 2, 28).daysUntil(LocalDate(2027, 3, 1)), 1);
    });

    test('addDays and fromEpochDay round-trip', () {
      final d = LocalDate(2028, 2, 29);
      expect(d.addDays(280), LocalDate(2028, 12, 5));
      expect(LocalDate.fromEpochDay(d.epochDay), d);
      expect(LocalDate.fromEpochDay(0), LocalDate(1970, 1, 1));
    });

    test('addMonths clamps to month end', () {
      expect(LocalDate(2027, 1, 31).addMonths(1), LocalDate(2027, 2, 28));
      expect(LocalDate(2027, 11, 15).addMonths(3), LocalDate(2028, 2, 15));
      expect(LocalDate(2027, 3, 15).addMonths(-3), LocalDate(2026, 12, 15));
    });

    test('parse, format, compare, equality', () {
      final d = LocalDate.parse('2026-12-02');
      expect(d.toIso(), '2026-12-02');
      expect(d.toString(), '2026-12-02');
      expect(d.toDateTime(), DateTime(2026, 12, 2));
      expect(d.isBefore(LocalDate(2026, 12, 3)), isTrue);
      expect(d.isAfter(LocalDate(2026, 12, 1)), isTrue);
      expect(d.compareTo(LocalDate(2026, 12, 2)), 0);
      expect(d.hashCode, LocalDate(2026, 12, 2).hashCode);
      expect(d == LocalDate(2026, 12, 3), isFalse);
      expect(
        LocalDate.fromDateTime(DateTime(2026, 12, 2, 23, 59)),
        LocalDate(2026, 12, 2),
      );
    });

    test('rejects invalid input', () {
      expect(() => LocalDate(2027, 2, 29), throwsArgumentError);
      expect(() => LocalDate.parse('2027/02/01'), throwsFormatException);
    });
  });

  group('Clock', () {
    test('FixedClock returns the set value', () {
      final clock = FixedClock(DateTime(2026, 12, 2, 23, 30));
      expect(clock.today(), LocalDate(2026, 12, 2));
      clock.set(DateTime(2026, 12, 3, 0, 5));
      expect(clock.today(), LocalDate(2026, 12, 3));
    });

    test('SystemClock is close to now', () {
      final diff = const SystemClock().now().difference(DateTime.now());
      expect(diff.inSeconds.abs(), lessThan(5));
    });
  });
}
