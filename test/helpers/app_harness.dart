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
  TestApp._(this.db, this.clock, this.caller, this.container);

  final AppDatabase db;
  final FixedClock clock;
  final FakePhoneCaller caller;
  final ProviderContainer container;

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
    final catalog = await testCatalog();
    final overrides = await tester.runAsync(() async {
      if (seedDemo) await DemoSeeder(db, clock).seedMother();
      if (seed != null) await seed(db, clock);
      return appOverrides(
        db: db,
        catalog: catalog,
        secrets: MemorySecretStore(),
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
    return TestApp._(db, clock, caller, container);
  }

  void go(String location) => container.read(appRouterProvider).go(location);
}

/// Lets drift streams deliver, then settles animations.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
}
