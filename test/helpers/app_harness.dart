import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pregnancy93/app.dart';
import 'package:pregnancy93/bootstrap.dart';
import 'package:pregnancy93/core/clock/clock.dart';
import 'package:pregnancy93/core/content/content_repository.dart';
import 'package:pregnancy93/core/db/app_database.dart';
import 'package:pregnancy93/core/notifications/notification_service.dart';
import 'package:pregnancy93/core/router/app_router.dart';
import 'package:pregnancy93/core/security/key_store.dart';
import 'package:pregnancy93/core/widgets/phone_caller.dart';
import 'package:pregnancy93/features/settings/data/demo_seeder.dart';

/// Records numbers instead of dialling.
class FakePhoneCaller extends PhoneCaller {
  final List<String> calls = [];

  @override
  Future<bool> call(String number) async {
    calls.add(number);
    return true;
  }
}

ContentCatalog? _catalog;

/// Loads bundled content once per test file.
Future<ContentCatalog> testCatalog() async =>
    _catalog ??= await ContentCatalog.load(rootBundle);

/// A running app on an in-memory database with a fixed clock.
class TestApp {
  TestApp._(
    this.db,
    this.clock,
    this.caller,
    this.container,
    this.notifications,
  );

  final AppDatabase db;
  final FixedClock clock;
  final FakePhoneCaller caller;
  final ProviderContainer container;
  final FakeNotificationService notifications;

  static final defaultNow = DateTime(2026, 12, 2, 10);

  static Future<TestApp> start(
    WidgetTester tester, {
    bool seedDemo = false,
    Future<void> Function(AppDatabase db, Clock clock)? seed,
    String? initialLocation,
    List<Override> extra = const [],
    DateTime? now,
  }) async {
    final clock = FixedClock(now ?? defaultNow);
    final db = AppDatabase.memory();
    final caller = FakePhoneCaller();
    final notifications = FakeNotificationService();
    final catalog = await testCatalog();
    final overrides = await tester.runAsync(() async {
      if (seedDemo) await DemoSeeder(db, clock).seedMother();
      if (seed != null) await seed(db, clock);
      return appOverrides(
        db: db,
        catalog: catalog,
        secrets: MemorySecretStore(),
        notifications: notifications,
        clock: clock,
      );
    });
    final container = ProviderContainer(
      overrides: [
        ...overrides!,
        phoneCallerProvider.overrideWithValue(caller),
        ...extra,
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const NinePlusThreeApp(),
      ),
    );
    await settle(tester);
    if (initialLocation != null) {
      container.read(appRouterProvider).go(initialLocation);
      await settle(tester);
    }
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.runAsync(db.close);
    });
    return TestApp._(db, clock, caller, container, notifications);
  }

  void go(String location) => container.read(appRouterProvider).go(location);
}

/// Runs a database write started from the test body. Writes that notify
/// stream listeners need the fake-async zone pumped while they complete, so
/// `tester.runAsync` alone would deadlock.
Future<T> write<T>(WidgetTester tester, Future<T> Function() action) async {
  final future = action();
  var done = false;
  T? result;
  Object? error;
  StackTrace? stack;
  unawaited(
    future.then(
      (v) {
        result = v;
        done = true;
      },
      onError: (Object e, StackTrace s) {
        error = e;
        stack = s;
        done = true;
      },
    ),
  );
  for (var i = 0; i < 200 && !done; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump();
  }
  if (error != null) Error.throwWithStackTrace(error!, stack!);
  if (!done) throw StateError('database write did not complete');
  await settle(tester);
  return result as T;
}

/// Lets drift streams deliver, then settles animations.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
}

/// Scrolls the screen's main list until [finder] is on screen, then lays the
/// frame out so taps land on the new position. `scrollUntilVisible` stops
/// once the widget is built (it may still be in the cache extent) and does
/// not pump after its final `ensureVisible`.
Future<void> scrollTo(
  WidgetTester tester,
  Finder finder, {
  double delta = 250,
}) async {
  await tester.scrollUntilVisible(
    finder,
    delta,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}
