import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/domain/local_date.dart';
import 'package:pregnancy93/domain/reminder_planner.dart';

ReminderCandidate c(
  String key,
  DateTime at, {
  ReminderChannel channel = ReminderChannel.care,
}) => ReminderCandidate(
  key: key,
  kind: ReminderKind.custom,
  channel: channel,
  at: at,
  route: '/r/$key',
);

void main() {
  final now = DateTime(2026, 12, 2, 10);

  group('quiet hours', () {
    const prefs = ReminderPreferences();
    test('default 21:00–07:00 wraps midnight', () {
      expect(prefs.isQuiet(21 * 60), isTrue);
      expect(prefs.isQuiet(23 * 60 + 59), isTrue);
      expect(prefs.isQuiet(6 * 60 + 59), isTrue);
      expect(prefs.isQuiet(7 * 60), isFalse);
      expect(prefs.isQuiet(20 * 60 + 59), isFalse);
    });
    test('same-day window and disabled window', () {
      const day = ReminderPreferences(
        quietStartMinutes: 13 * 60,
        quietEndMinutes: 14 * 60,
      );
      expect(day.isQuiet(13 * 60 + 30), isTrue);
      expect(day.isQuiet(14 * 60), isFalse);
      const off = ReminderPreferences(
        quietStartMinutes: 60,
        quietEndMinutes: 60,
      );
      expect(off.isQuiet(60), isFalse);
    });
    test('evening items move to 07:00 next day, early items to 07:00', () {
      expect(
        prefs.shiftOutOfQuietHours(DateTime(2026, 12, 2, 22, 30)),
        DateTime(2026, 12, 3, 7),
      );
      expect(
        prefs.shiftOutOfQuietHours(DateTime(2026, 12, 3, 5)),
        DateTime(2026, 12, 3, 7),
      );
      expect(
        prefs.shiftOutOfQuietHours(DateTime(2026, 12, 3, 9)),
        DateTime(2026, 12, 3, 9),
      );
    });
    test('critical reminders also respect quiet hours', () {
      final plan = planNotifications([
        c('x', DateTime(2026, 12, 2, 23), channel: ReminderChannel.critical),
      ], now: now);
      expect(plan.single.at, DateTime(2026, 12, 3, 7));
    });
  });

  group('daily cap (alert fatigue)', () {
    test('at most 3 non-critical per day; the rest merge into a digest', () {
      final items = [
        for (var i = 0; i < 6; i++) c('n$i', DateTime(2026, 12, 3, 9, i)),
        c('crit', DateTime(2026, 12, 3, 8), channel: ReminderChannel.critical),
      ];
      final plan = planNotifications(items, now: now);
      final nonCritical = plan.where(
        (p) => p.channel != ReminderChannel.critical,
      );
      expect(nonCritical, hasLength(3));
      final digest = plan.singleWhere((p) => p.isDigest);
      expect(digest.items.map((i) => i.key), ['n2', 'n3', 'n4', 'n5']);
      expect(digest.route, '/reminders');
      expect(digest.channel, ReminderChannel.care);
      expect(
        plan.where((p) => p.channel == ReminderChannel.critical),
        hasLength(1),
      );
    });

    test('exactly at the cap: no digest', () {
      final plan = planNotifications([
        for (var i = 0; i < 3; i++) c('n$i', DateTime(2026, 12, 3, 9, i)),
      ], now: now);
      expect(plan.where((p) => p.isDigest), isEmpty);
      expect(plan, hasLength(3));
    });

    test('a wellness-only digest uses the wellness channel', () {
      final plan = planNotifications(
        [
          for (var i = 0; i < 3; i++)
            c(
              'w$i',
              DateTime(2026, 12, 3, 9, i),
              channel: ReminderChannel.wellness,
            ),
        ],
        now: now,
        prefs: const ReminderPreferences(dailyCap: 1),
      );
      expect(plan.single.isDigest, isTrue);
      expect(plan.single.channel, ReminderChannel.wellness);
    });

    test('caps count per day separately', () {
      final plan = planNotifications([
        for (var i = 0; i < 3; i++) c('a$i', DateTime(2026, 12, 3, 9, i)),
        for (var i = 0; i < 3; i++) c('b$i', DateTime(2026, 12, 4, 9, i)),
      ], now: now);
      expect(plan.where((p) => p.isDigest), isEmpty);
      expect(plan, hasLength(6));
    });
  });

  group('filtering and ids', () {
    test('past, beyond horizon and disabled wellness are dropped', () {
      final plan = planNotifications(
        [
          c('past', DateTime(2026, 12, 2, 9)),
          c('far', DateTime(2027, 3, 1, 9)),
          c('w', DateTime(2026, 12, 3, 9), channel: ReminderChannel.wellness),
          c('ok', DateTime(2026, 12, 3, 9)),
        ],
        now: now,
        prefs: const ReminderPreferences(wellnessEnabled: false),
      );
      expect(plan.single.items.single.key, 'ok');
      expect(plan.single.route, '/r/ok');
    });

    test('ids are stable and positive', () {
      expect(stableNotificationId('anc:1'), stableNotificationId('anc:1'));
      expect(
        stableNotificationId('anc:1'),
        isNot(stableNotificationId('anc:2')),
      );
      expect(stableNotificationId('x'), greaterThanOrEqualTo(0));
      final plan = planNotifications([
        c('k', DateTime(2026, 12, 3, 9)),
      ], now: now);
      expect(plan.single.id, stableNotificationId('k'));
    });

    test('same time sorts by key', () {
      final plan = planNotifications([
        c('b', DateTime(2026, 12, 3, 9)),
        c('a', DateTime(2026, 12, 3, 9)),
      ], now: now);
      expect(plan.map((p) => p.items.single.key), ['a', 'b']);
    });
  });

  group('candidate builders', () {
    test('visit reminder is the evening before at 18:00', () {
      final r = visitReminder(
        visitId: 'v1',
        date: LocalDate(2026, 12, 5),
        route: '/anc',
        label: 'ANC',
      );
      expect(r.at, DateTime(2026, 12, 4, 18));
      expect(
        (r.key, r.channel, r.refId, r.label, r.isCritical),
        ('anc:v1', ReminderChannel.care, 'v1', 'ANC', false),
      );
    });

    test('wellness check-ins daily at 19:00', () {
      final list = wellnessCheckIns(
        from: LocalDate(2026, 12, 2),
        route: '/wellness',
        days: 3,
      );
      expect(list.map((e) => e.at), [
        DateTime(2026, 12, 2, 19),
        DateTime(2026, 12, 3, 19),
        DateTime(2026, 12, 4, 19),
      ]);
      expect(list.first.channel, ReminderChannel.wellness);
    });
  });
}
