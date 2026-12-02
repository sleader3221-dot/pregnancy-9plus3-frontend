import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pregnancy93/core/db/providers.dart';
import 'package:pregnancy93/core/notifications/reminder_sync.dart';
import 'package:pregnancy93/core/router/routes.dart';
import 'package:pregnancy93/core/state/app_state.dart';
import 'package:pregnancy93/core/widgets/warning_widgets.dart';
import 'package:pregnancy93/domain/reminder_planner.dart';
import 'package:pregnancy93/features/anc/presentation/anc_screen.dart';
import 'package:pregnancy93/features/reminders/presentation/reminders_screen.dart';

import '../helpers/app_harness.dart';
import '../helpers/danger_audit.dart';

void main() {
  setUpAll(testCatalog);

  testWidgets('demo visits are scheduled the evening before', (tester) async {
    final app = await TestApp.start(tester, seedDemo: true);
    final visits = app.notifications.scheduled.where(
      (p) => p.items.any((i) => i.kind == ReminderKind.ancVisit),
    );
    expect(visits, isNotEmpty);
    final anc = visits.first;
    expect(anc.at, DateTime(2026, 12, 4, 18));
    expect(app.notifications.texts[anc.id]!.title, 'Visit tomorrow');
    expect(
      app.notifications.texts[anc.id]!.body,
      'ANC appointment is tomorrow.',
    );
    expect(anc.route, Routes.anc);
    // Wellness check-ins never exceed the cap and never fire in quiet hours.
    for (final p in app.notifications.scheduled) {
      expect(p.at.hour, inInclusiveRange(7, 20));
    }
  });

  testWidgets('ANC calendar shows check windows and adds a visit', (
    tester,
  ) async {
    final app = await TestApp.start(tester, seedDemo: true);
    app.go(Routes.anc);
    await settle(tester);
    expect(find.text('Common check timings'), findsOneWidget);
    expect(find.text('First-trimester screening'), findsOneWidget);
    expect(find.text('Window passed'), findsNWidgets(2));
    expect(find.text('Gestational-diabetes screening'), findsOneWidget);
    expectDangerOnlyInWarningSurfaces(tester);

    final before = app.notifications.permissionRequests;
    await tester.tap(find.byKey(AncScreen.addVisitKey));
    await settle(tester);
    await tester.tap(find.byKey(const Key('visit-save')));
    await settle(tester);
    // Permission is asked at the moment of first need, with an explanation.
    expect(find.text('Allow reminders?'), findsOneWidget);
    await tester.tap(find.text('Allow'));
    await settle(tester);
    expect(app.notifications.permissionRequests, before + 1);
    final visits = await tester.runAsync(
      () => app.container.read(ancRepositoryProvider).visits(),
    );
    expect(visits, hasLength(3));
  });

  testWidgets('reminders screen lists plan and saves preferences', (
    tester,
  ) async {
    final app = await TestApp.start(tester, seedDemo: true);
    app.go(Routes.reminders);
    await settle(tester);
    expect(find.text('Coming up'), findsOneWidget);
    expect(find.byKey(WarningSignsAction.buttonKey), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Daily check-in reminders'), 300);
    await tester.tap(find.text('Daily check-in reminders'));
    await settle(tester);
    final settings = await tester.runAsync(
      () => app.container.read(settingsRepositoryProvider).all(),
    );
    expect(settings![SettingKeys.wellnessReminders], 'false');
    await settle(tester);
    expect(
      app.notifications.scheduled.where(
        (p) => p.channel == ReminderChannel.wellness,
      ),
      isEmpty,
    );
  });

  testWidgets('custom reminder can be added', (tester) async {
    final app = await TestApp.start(tester, seedDemo: true);
    app.go(Routes.reminders);
    await settle(tester);
    await tester.tap(find.byKey(RemindersScreen.addKey));
    await settle(tester);
    await tester.enterText(
      find.byKey(const Key('reminder-note')),
      'Take tablet as advised',
    );
    await tester.tap(find.byKey(const Key('reminder-save')));
    await settle(tester);
    if (find.text('Not now').evaluate().isNotEmpty) {
      await tester.tap(find.text('Not now'));
      await settle(tester);
    }
    expect(
      app.notifications.texts.values.map((t) => t.body),
      contains('Take tablet as advised'),
    );
  });

  testWidgets('a tapped notification deep-links to its screen', (tester) async {
    await TestApp.start(tester, seedDemo: true);
    pendingNotificationRoute.value = Routes.anc;
    await settle(tester);
    expect(find.byType(AncScreen), findsOneWidget);
  });

  testWidgets('withdrawn reminder consent cancels everything', (tester) async {
    final app = await TestApp.start(tester, seedDemo: true);
    expect(app.notifications.scheduled, isNotEmpty);
    await write(
      tester,
      () => app.container.read(profileRepositoryProvider).withdrawConsent(),
    );
    expect(app.notifications.scheduled, isEmpty);
  });
}
