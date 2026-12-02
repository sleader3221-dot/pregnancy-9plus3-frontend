import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pregnancy93/core/router/app_shell.dart';
import 'package:pregnancy93/core/router/routes.dart';
import 'package:pregnancy93/core/widgets/educational_footer.dart';
import 'package:pregnancy93/core/widgets/warning_widgets.dart';
import 'package:pregnancy93/features/child_immunisation/presentation/baby_screen.dart';
import 'package:pregnancy93/features/home/presentation/home_screen.dart';
import 'package:pregnancy93/features/pregnancy/presentation/journey_screen.dart';
import 'package:pregnancy93/features/pregnancy/presentation/week_screen.dart';
import 'package:pregnancy93/features/settings/presentation/more_screen.dart';
import 'package:pregnancy93/features/warning_signs/presentation/warning_signs_screen.dart';
import 'package:pregnancy93/features/wellness/data/health_repository.dart';
import 'package:pregnancy93/features/wellness/presentation/wellness_log_screen.dart';

import '../helpers/app_harness.dart';
import '../helpers/danger_audit.dart';

void main() {
  setUpAll(testCatalog);

  group('bottom navigation (mock-up slide 19)', () {
    final tabs = <(int, Type)>[
      (1, JourneyScreen),
      (2, WellnessLogScreen),
      (3, BabyScreen),
      (4, MoreScreen),
      (0, HomeScreen),
    ];
    for (final (index, type) in tabs) {
      testWidgets('tab $index opens $type with warning signs one tap away', (
        tester,
      ) async {
        await TestApp.start(tester, seedDemo: true);
        await tester.tap(find.byKey(AppShell.navKey(index)));
        await settle(tester);
        expect(find.byType(type), findsOneWidget);
        expect(find.byKey(WarningSignsAction.buttonKey), findsOneWidget);
        expectDangerOnlyInWarningSurfaces(tester);
        await tester.tap(find.byKey(WarningSignsAction.buttonKey));
        await tester.pump(); // S2: no transition, no wait
        expect(find.byType(WarningSignsScreen), findsOneWidget);
      });
    }

    for (final route in [
      Routes.journey,
      Routes.wellness,
      Routes.child,
      Routes.more,
    ]) {
      testWidgets('$route meets tap-target, label and contrast guidelines', (
        tester,
      ) async {
        final handle = tester.ensureSemantics();
        final app = await TestApp.start(tester, seedDemo: true);
        app.go(route);
        await settle(tester);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        handle.dispose();
      });

      testWidgets('$route ends with the educational footer (S8)', (
        tester,
      ) async {
        final app = await TestApp.start(tester, seedDemo: true);
        app.go(route);
        await settle(tester);
        await scrollTo(tester, find.byType(EducationalFooter));
        expect(find.byType(EducationalFooter), findsOneWidget);
      });
    }
  });

  group('home links', () {
    testWidgets('"Log BP & weight" opens the Log tab', (tester) async {
      await TestApp.start(tester, seedDemo: true);
      await scrollTo(tester, find.text('Log BP & weight'));
      await tester.tap(find.text('Log BP & weight'));
      await settle(tester);
      expect(find.byType(WellnessLogScreen), findsOneWidget);
    });

    testWidgets('"Know your baby" opens the Baby tab', (tester) async {
      await TestApp.start(tester, seedDemo: true);
      await scrollTo(tester, find.text('Know your baby'));
      await tester.tap(find.text('Know your baby'));
      await settle(tester);
      expect(find.byType(BabyScreen), findsOneWidget);
    });

    testWidgets('"See baby growth" opens this week', (tester) async {
      await TestApp.start(tester, seedDemo: true);
      await tester.tap(find.text('See baby growth'));
      await settle(tester);
      expect(find.byType(WeekScreen), findsOneWidget);
      expect(find.text('Week 24 of 40'), findsOneWidget);
    });

    testWidgets('red-flag "Get help" opens warning signs instantly', (
      tester,
    ) async {
      await TestApp.start(tester, seedDemo: true);
      await scrollTo(tester, find.text('Get help'));
      await tester.tap(find.text('Get help'));
      await tester.pump();
      expect(find.byType(WarningSignsScreen), findsOneWidget);
      expect(find.text('Support • not diagnosis'), findsOneWidget);
    });
  });

  group('log tab (SPEC 7.5, rule S1)', () {
    Future<void> enterBp(WidgetTester tester, String sys, String dia) async {
      await tester.tap(find.byKey(WellnessLogScreen.bpTileKey));
      await settle(tester);
      await tester.enterText(find.byKey(const Key('bp-systolic')), sys);
      await tester.enterText(find.byKey(const Key('bp-diastolic')), dia);
      await tester.tap(find.byKey(const Key('number-save')));
      await settle(tester);
    }

    Future<void> save(WidgetTester tester) async {
      await scrollTo(tester, find.byKey(WellnessLogScreen.saveKey));
      await tester.tap(find.byKey(WellnessLogScreen.saveKey));
      await settle(tester);
    }

    testWidgets('urgent BP opens the warning-sign screen', (tester) async {
      final app = await TestApp.start(tester, seedDemo: true);
      app.go(Routes.wellness);
      await settle(tester);
      await enterBp(tester, '165', '100');
      expect(find.text('165/100'), findsOneWidget);
      await save(tester);
      expect(find.byType(WarningSignsScreen), findsOneWidget);
    });

    testWidgets('BP at the clinic limit says "Contact your clinic today"', (
      tester,
    ) async {
      final app = await TestApp.start(tester, seedDemo: true);
      app.go(Routes.wellness);
      await settle(tester);
      await enterBp(tester, '142', '88');
      await save(tester);
      expect(find.text('Contact your clinic today'), findsOneWidget);
    });

    testWidgets('mood, water and BP below limits are saved quietly', (
      tester,
    ) async {
      final app = await TestApp.start(tester, seedDemo: true);
      app.go(Routes.wellness);
      await settle(tester);
      await enterBp(tester, '112', '72');
      await tester.tap(find.text('Nausea'));
      await scrollTo(tester, find.byKey(const Key('mood-calm')));
      await tester.tap(find.byKey(const Key('mood-calm')));
      await scrollTo(tester, find.byKey(const Key('glass-plus')));
      await tester.tap(find.byKey(const Key('glass-plus')));
      await tester.tap(find.byKey(const Key('glass-plus')));
      await tester.pump();
      expect(find.text('2 glasses'), findsOneWidget);
      await save(tester);
      expect(find.text('Saved. Thank you for checking in.'), findsOneWidget);
      expect(find.byType(WarningSignsScreen), findsNothing);
      expect(find.textContaining('normal'), findsNothing);
      final rows = await tester.runAsync(
        () => app.db.select(app.db.healthEntries).get(),
      );
      final today = rows!.where(
        (r) => r.recordedAt.isAfter(DateTime(2026, 12, 2)),
      );
      expect(today.map((r) => HealthEntryType.fromKey(r.type)).toSet(), {
        HealthEntryType.bp,
        HealthEntryType.symptom,
        HealthEntryType.mood,
        HealthEntryType.hydration,
      });
    });

    testWidgets('saving with nothing entered asks for an entry', (
      tester,
    ) async {
      final app = await TestApp.start(tester, seedDemo: true);
      app.go(Routes.wellness);
      await settle(tester);
      await save(tester);
      expect(find.text('Add at least one entry to save.'), findsOneWidget);
    });
  });

  group('baby tab', () {
    testWidgets('shows the UIP schedule as a personal tracker (S6)', (
      tester,
    ) async {
      final app = await TestApp.start(tester, seedDemo: true);
      app.go(Routes.child);
      await settle(tester);
      expect(find.text('Baby this week'.toUpperCase()), findsOneWidget);
      await scrollTo(tester, find.text('At birth'));
      expect(
        find.text(
          'A personal tracker. Your MCP / vaccination card is the official '
          'record.',
        ),
        findsOneWidget,
      );
      expect(find.text('BCG'), findsOneWidget);
      await scrollTo(tester, find.text('6 weeks'));
      expect(find.text('Pentavalent-1'), findsOneWidget);
      await scrollTo(tester, find.text('9 months'));
      expect(find.text('MR-1'), findsOneWidget);
    });
  });

  group('more tab', () {
    testWidgets('shows the profile, stats and care team', (tester) async {
      final app = await TestApp.start(tester, seedDemo: true);
      app.go(Routes.more);
      await settle(tester);
      expect(find.text('Meera'), findsOneWidget);
      expect(find.text('Mom-to-be'), findsOneWidget);
      expect(find.text('24'), findsOneWidget);
      await scrollTo(tester, find.text('Nothing recorded'));
      expect(find.text('Nothing recorded'), findsOneWidget);
      await scrollTo(tester, find.text('Add emergency contact'));
      expect(find.text('Add emergency contact'), findsOneWidget);
    });
  });
}
