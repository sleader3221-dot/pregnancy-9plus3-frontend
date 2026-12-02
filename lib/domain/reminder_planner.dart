/// Turns care schedules into a capped, quiet-hours-aware notification plan
/// (SPEC 7.6). Pure Dart; `now` is always passed in.
library;

import 'local_date.dart';

/// Notification channels.
enum ReminderChannel {
  /// Warning-sign follow-ups, overdue vaccines.
  critical,

  /// Visits and doses.
  care,

  /// Check-ins (the user can turn these off).
  wellness,
}

enum ReminderKind {
  ancVisit,
  vaccineDue,
  vaccineOverdue,
  wellness,
  custom,
  warningFollowUp,
}

/// Something the user may be reminded about.
class ReminderCandidate {
  const ReminderCandidate({
    required this.key,
    required this.kind,
    required this.channel,
    required this.at,
    required this.route,
    this.refId,
    this.label,
  });

  /// Stable identity (e.g. `anc:<visitId>`); drives the notification id.
  final String key;
  final ReminderKind kind;
  final ReminderChannel channel;
  final DateTime at;

  /// go_router location opened when the notification is tapped.
  final String route;
  final String? refId;

  /// Free text (custom reminders, vaccine or visit name).
  final String? label;

  bool get isCritical => channel == ReminderChannel.critical;
}

/// A notification ready to schedule.
class PlannedNotification {
  const PlannedNotification({
    required this.id,
    required this.at,
    required this.channel,
    required this.route,
    required this.items,
  });

  final int id;
  final DateTime at;
  final ReminderChannel channel;
  final String route;

  /// One item, or several merged into a daily digest.
  final List<ReminderCandidate> items;

  bool get isDigest => items.length > 1;
}

/// User-controlled alert-fatigue settings.
class ReminderPreferences {
  const ReminderPreferences({
    this.quietStartMinutes = 21 * 60,
    this.quietEndMinutes = 7 * 60,
    this.dailyCap = 3,
    this.wellnessEnabled = true,
  }) : assert(dailyCap >= 1);

  final int quietStartMinutes;
  final int quietEndMinutes;

  /// Maximum non-critical notifications per day (the digest counts as one).
  final int dailyCap;
  final bool wellnessEnabled;

  bool isQuiet(int minuteOfDay) {
    if (quietStartMinutes == quietEndMinutes) return false;
    if (quietStartMinutes < quietEndMinutes) {
      return minuteOfDay >= quietStartMinutes && minuteOfDay < quietEndMinutes;
    }
    return minuteOfDay >= quietStartMinutes || minuteOfDay < quietEndMinutes;
  }

  /// Moves [at] to the end of quiet hours if it falls inside them.
  /// Critical reminders also respect quiet hours.
  DateTime shiftOutOfQuietHours(DateTime at) {
    final minute = at.hour * 60 + at.minute;
    if (!isQuiet(minute)) return at;
    final endHour = quietEndMinutes ~/ 60;
    final endMinute = quietEndMinutes % 60;
    var day = DateTime(at.year, at.month, at.day, endHour, endMinute);
    if (!day.isAfter(at)) {
      day = DateTime(at.year, at.month, at.day + 1, endHour, endMinute);
    }
    return day;
  }
}

/// Stable 31-bit id from a string key (FNV-1a), so rescheduling is idempotent.
int stableNotificationId(String key) {
  var hash = 0x811c9dc5;
  for (final unit in key.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0xffffffff;
  }
  return hash & 0x7fffffff;
}

/// Builds the notification plan from [candidates].
///
/// - Past items and items beyond [horizonDays] are dropped.
/// - Wellness items are dropped when the user turned them off.
/// - Every item is moved out of quiet hours.
/// - Per day, critical items are always sent; non-critical items beyond the
///   cap are merged into one digest so the day never exceeds the cap.
List<PlannedNotification> planNotifications(
  List<ReminderCandidate> candidates, {
  required DateTime now,
  ReminderPreferences prefs = const ReminderPreferences(),
  int horizonDays = 60,
  String digestRoute = '/reminders',
}) {
  final horizon = now.add(Duration(days: horizonDays));
  final shifted = <ReminderCandidate>[];
  for (final c in candidates) {
    if (c.channel == ReminderChannel.wellness && !prefs.wellnessEnabled) {
      continue;
    }
    final at = prefs.shiftOutOfQuietHours(c.at);
    if (!at.isAfter(now) || at.isAfter(horizon)) continue;
    shifted.add(
      ReminderCandidate(
        key: c.key,
        kind: c.kind,
        channel: c.channel,
        at: at,
        route: c.route,
        refId: c.refId,
        label: c.label,
      ),
    );
  }
  shifted.sort((a, b) {
    final t = a.at.compareTo(b.at);
    return t != 0 ? t : a.key.compareTo(b.key);
  });

  final byDay = <LocalDate, List<ReminderCandidate>>{};
  for (final c in shifted) {
    byDay.putIfAbsent(LocalDate.fromDateTime(c.at), () => []).add(c);
  }

  final plan = <PlannedNotification>[];
  for (final entry in byDay.entries) {
    final normal = <ReminderCandidate>[];
    for (final c in entry.value) {
      if (c.isCritical) {
        plan.add(_single(c));
      } else {
        normal.add(c);
      }
    }
    if (normal.length <= prefs.dailyCap) {
      plan.addAll(normal.map(_single));
    } else {
      final keep = prefs.dailyCap - 1;
      plan.addAll(normal.take(keep).map(_single));
      final rest = normal.skip(keep).toList();
      plan.add(
        PlannedNotification(
          id: stableNotificationId('digest:${entry.key.toIso()}'),
          at: rest.first.at,
          channel: rest.any((c) => c.channel == ReminderChannel.care)
              ? ReminderChannel.care
              : ReminderChannel.wellness,
          route: digestRoute,
          items: rest,
        ),
      );
    }
  }
  plan.sort((a, b) => a.at.compareTo(b.at));
  return plan;
}

PlannedNotification _single(ReminderCandidate c) => PlannedNotification(
  id: stableNotificationId(c.key),
  at: c.at,
  channel: c.channel,
  route: c.route,
  items: [c],
);

/// Reminder for a visit: the evening before at 18:00.
ReminderCandidate visitReminder({
  required String visitId,
  required LocalDate date,
  required String route,
  String? label,
}) {
  final d = date.addDays(-1);
  return ReminderCandidate(
    key: 'anc:$visitId',
    kind: ReminderKind.ancVisit,
    channel: ReminderChannel.care,
    at: DateTime(d.year, d.month, d.day, 18),
    route: route,
    refId: visitId,
    label: label,
  );
}

/// Daily wellness check-in at 19:00 for the next [days] days.
List<ReminderCandidate> wellnessCheckIns({
  required LocalDate from,
  required String route,
  int days = 14,
}) => [
  for (var i = 0; i < days; i++)
    () {
      final d = from.addDays(i);
      return ReminderCandidate(
        key: 'wellness:${d.toIso()}',
        kind: ReminderKind.wellness,
        channel: ReminderChannel.wellness,
        at: DateTime(d.year, d.month, d.day, 19),
        route: route,
      );
    }(),
];
