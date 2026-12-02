import '../../domain/local_date.dart';

/// The only source of "now" in the app. Inject a [FixedClock] in tests.
abstract class Clock {
  const Clock();

  DateTime now();

  /// Today's date in the device's local time zone (Asia/Kolkata in India).
  LocalDate today() => LocalDate.fromDateTime(now());
}

class SystemClock extends Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}

class FixedClock extends Clock {
  FixedClock(this._now);

  DateTime _now;

  void set(DateTime value) => _now = value;

  @override
  DateTime now() => _now;
}
