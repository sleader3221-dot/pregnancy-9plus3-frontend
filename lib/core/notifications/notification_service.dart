import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../domain/reminder_planner.dart';

/// Text for one planned notification, already localised.
class NotificationText {
  const NotificationText(this.title, this.body);
  final String title;
  final String body;
}

/// Localised channel names (Android settings show these).
class ChannelNames {
  const ChannelNames({
    required this.critical,
    required this.care,
    required this.wellness,
  });
  final String critical;
  final String care;
  final String wellness;
}

/// Schedules local notifications. A fake is used in tests.
abstract class NotificationService {
  Future<void> init({
    required ChannelNames channels,
    required void Function(String route) onTap,
  });

  /// Route of the notification that launched the app, if any.
  Future<String?> launchRoute();

  /// Asks for POST_NOTIFICATIONS (Android 13+) — only at the moment of need.
  Future<bool> requestPermission();

  Future<bool> permissionGranted();

  /// Idempotent: cancels everything, then schedules [plan].
  Future<void> replaceAll(
    List<PlannedNotification> plan,
    NotificationText Function(PlannedNotification) text,
  );

  Future<void> cancelAll();
}

class LocalNotificationService implements NotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();
  var _ready = false;

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  static const _channelIds = {
    ReminderChannel.critical: 'critical',
    ReminderChannel.care: 'care',
    ReminderChannel.wellness: 'wellness',
  };

  @override
  Future<void> init({
    required ChannelNames channels,
    required void Function(String route) onTap,
  }) async {
    tzdata.initializeTimeZones();
    try {
      final zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));
    } on Object {
      tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: (r) {
        final route = r.payload;
        if (route != null && route.startsWith('/')) onTap(route);
      },
    );
    final android = _android;
    if (android != null) {
      for (final (id, name, importance) in [
        ('critical', channels.critical, Importance.max),
        ('care', channels.care, Importance.high),
        ('wellness', channels.wellness, Importance.defaultImportance),
      ]) {
        await android.createNotificationChannel(
          AndroidNotificationChannel(id, name, importance: importance),
        );
      }
    }
    _ready = true;
  }

  @override
  Future<String?> launchRoute() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details?.didNotificationLaunchApp ?? false) {
      return details!.notificationResponse?.payload;
    }
    return null;
  }

  @override
  Future<bool> requestPermission() async =>
      await _android?.requestNotificationsPermission() ?? false;

  @override
  Future<bool> permissionGranted() async =>
      await _android?.areNotificationsEnabled() ?? false;

  @override
  Future<void> replaceAll(
    List<PlannedNotification> plan,
    NotificationText Function(PlannedNotification) text,
  ) async {
    if (!_ready) return;
    await _plugin.cancelAll();
    // Android limits pending alarms; the plan horizon keeps this small.
    for (final p in plan.take(400)) {
      final t = text(p);
      final channel = _channelIds[p.channel]!;
      await _plugin.zonedSchedule(
        id: p.id,
        title: t.title,
        body: t.body,
        payload: p.route,
        scheduledDate: tz.TZDateTime.from(p.at, tz.local),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            channel,
            channel,
            importance: p.channel == ReminderChannel.critical
                ? Importance.max
                : Importance.high,
            priority: p.channel == ReminderChannel.critical
                ? Priority.max
                : Priority.high,
            styleInformation: BigTextStyleInformation(t.body),
          ),
        ),
      );
    }
  }

  @override
  Future<void> cancelAll() => _plugin.cancelAll();
}

/// In-memory implementation for tests and for platforms without notifications.
class FakeNotificationService implements NotificationService {
  List<PlannedNotification> scheduled = [];
  final texts = <int, NotificationText>{};
  var granted = false;
  var permissionRequests = 0;
  String? pendingLaunchRoute;
  void Function(String route)? onTap;

  @override
  Future<void> init({
    required ChannelNames channels,
    required void Function(String route) onTap,
  }) async => this.onTap = onTap;

  @override
  Future<String?> launchRoute() async => pendingLaunchRoute;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return granted = true;
  }

  @override
  Future<bool> permissionGranted() async => granted;

  @override
  Future<void> replaceAll(
    List<PlannedNotification> plan,
    NotificationText Function(PlannedNotification) text,
  ) async {
    scheduled = List.of(plan);
    texts
      ..clear()
      ..addAll({for (final p in plan) p.id: text(p)});
  }

  @override
  Future<void> cancelAll() async => scheduled = [];
}

/// Overridden at start-up with [LocalNotificationService].
final notificationServiceProvider = Provider<NotificationService>(
  (ref) => FakeNotificationService(),
);
