import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pregnancy93/core/router/routes.dart';
import 'package:pregnancy93/core/widgets/educational_footer.dart';
import 'package:pregnancy93/core/widgets/warning_widgets.dart';
import 'package:pregnancy93/features/home/presentation/home_screen.dart';
import 'package:pregnancy93/features/onboarding/presentation/onboarding_screen.dart';
import 'package:pregnancy93/features/warning_signs/presentation/warning_signs_screen.dart';

import '../helpers/app_harness.dart';
import '../helpers/danger_audit.dart';

void main() {
  setUpAll(testCatalog);

  group('onboarding', () {
    testWidgets('fresh install walks through to week 1 home', (tester) async {
      final app = await TestApp.start(tester);
      expect(find.byType(OnboardingScreen), findsOneWidget);
      // Welcome page (deck slide 2) first.
      expect(find.text('Get started'), findsOneWidget);
      await tester.tap(find.byKey(OnboardingScreen.getStartedKey));
      await settle(tester);

      Future<void> next() async {
        await tester.tap(find.byKey(OnboardingScreen.nextKey));
        await settle(tester);
      }

      await next(); // language
      await next(); // privacy
      final nextButton = tester.widget<FilledButton>(
        find.byKey(OnboardingScreen.nextKey),
      );
      expect(nextButton.onPressed, isNull, reason: 'core consent required');
      await tester.tap(find.text('Store my care information on this phone'));
      await settle(tester);
      await next(); // consent
      await next(); // dates: nothing entered
      expect(find.text('Please enter your LMP or your due date.'), findsOne);
      await tester.tap(find.byKey(const Key('pick-lmp')));
      await settle(tester);
      await tester.tap(find.text('OK'));
      await settle(tester);
      await next();
      await next(); // profile: name missing
      expect(find.text('Please enter a name.'), findsOneWidget);
      await tester.enterText(find.byKey(const Key('field-name')), 'Meera');
      await next();
      await tester.tap(find.byKey(OnboardingScreen.startKey));
      await settle(tester);

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('Hello, Meera'), findsOneWidget);
      expect(find.text('Week 1'), findsOneWidget);
      expect(find.text('(1st trimester)'), findsOneWidget);
      final consent = await tester.runAsync(
        () => app.db.select(app.db.consentRecords).get(),
      );
      expect(consent!.single.purposes, contains('core'));
    });

    testWidgets('warning signs are reachable before onboarding', (
      tester,
    ) async {
      await TestApp.start(tester);
      await tester.tap(find.byKey(WarningSignsAction.buttonKey));
      await tester.pump();
      expect(find.byType(WarningSignsScreen), findsOneWidget);
    });
  });

  group('home (demo Meera, week 24)', () {
    testWidgets('shows the deck layout', (tester) async {
      await TestApp.start(tester, seedDemo: true);
      expect(find.text('Hello, Meera'), findsOneWidget);
      expect(find.text('Week 24'), findsOneWidget);
      expect(find.text('(2nd trimester)'), findsOneWidget);
      expect(find.textContaining('Calculated from your LMP'), findsOneWidget);
      expect(find.text('ANC appointment'), findsOneWidget);
      expect(find.text('in 3 days'), findsOneWidget);
      await scrollTo(tester, find.text('Your care overview'));
      expect(find.text('Your care overview'), findsOneWidget);
      await scrollTo(tester, find.text('Hydration • Mood check • Rest'));
      expect(find.text('Hydration • Mood check • Rest'), findsOneWidget);
      await scrollTo(tester, find.byKey(WarningSignsEntryCard.cardKey));
      expect(find.byType(EducationalFooter), findsOneWidget);
      expectDangerOnlyInWarningSurfaces(tester);
    });

    testWidgets('warning card opens instantly and calls 108 (S2/S3)', (
      tester,
    ) async {
      final app = await TestApp.start(tester, seedDemo: true);
      await scrollTo(tester, find.byKey(WarningSignsEntryCard.cardKey));
      await tester.tap(find.byKey(WarningSignsEntryCard.cardKey));
      await tester.pump(); // one frame: no transition animation
      expect(find.byType(WarningSignsScreen), findsOneWidget);
      expect(find.text('DO NOT WAIT FOR THE APP'), findsOneWidget);
      expect(find.text('Vaginal bleeding.'), findsOneWidget);
      await tester.tap(find.byKey(WarningSignsScreen.callEmergencyKey));
      await tester.pump();
      expect(app.caller.calls, ['108']);
    });

    testWidgets('reduced movement message from week 24 (S4)', (tester) async {
      await TestApp.start(tester, seedDemo: true);
      await tester.tap(find.byKey(WarningSignsAction.buttonKey));
      await tester.pump();
      const s4 =
          'If movements are less than usual, stopped or changed, contact '
          'your maternity unit immediately. Do not wait until the next day.';
      await scrollTo(tester, find.text(s4));
      expect(find.text(s4), findsOneWidget);
    });

    testWidgets('stage card opens the week 24 card', (tester) async {
      await TestApp.start(tester, seedDemo: true);
      await tester.tap(find.byKey(HomeScreen.stageCardKey));
      await settle(tester);
      expect(find.text('Week 24 of 40'), findsOneWidget);
      expect(find.text('Baby this week'), findsOneWidget);
      expect(
        find.textContaining("The baby's brain and lungs continue developing"),
        findsOneWidget,
      );
      expect(find.text('Pending clinical review'), findsWidgets);
      expectDangerOnlyInWarningSurfaces(tester);
    });
  });

  group('S2 + S8 on every main screen', () {
    for (final route in [
      Routes.home,
      Routes.weekPath(24),
      Routes.weekPath(41),
      Routes.tips,
      Routes.settings,
    ]) {
      testWidgets('$route has the warning-signs action', (tester) async {
        final app = await TestApp.start(tester, seedDemo: true);
        app.go(route);
        await settle(tester);
        expect(find.byKey(WarningSignsAction.buttonKey), findsOneWidget);
        await tester.tap(find.byKey(WarningSignsAction.buttonKey));
        await tester.pump();
        expect(find.byType(WarningSignsScreen), findsOneWidget);
      });
    }

    for (final route in [Routes.weekPath(24), Routes.tips]) {
      testWidgets('$route ends with the educational footer', (tester) async {
        final app = await TestApp.start(tester, seedDemo: true);
        app.go(route);
        await settle(tester);
        await scrollTo(tester, find.byType(EducationalFooter));
        expect(find.byType(EducationalFooter), findsOneWidget);
      });
    }

    testWidgets('week 41 shows week-40 content and the past-due banner', (
      tester,
    ) async {
      final app = await TestApp.start(tester, seedDemo: true);
      app.go(Routes.weekPath(41));
      await settle(tester);
      expect(find.text('Week 40 of 40'), findsOneWidget);
      expect(
        find.text("Past your due date — follow your hospital's plan."),
        findsOneWidget,
      );
    });
  });

  group('accessibility', () {
    for (final route in [Routes.home, Routes.warningSigns]) {
      testWidgets('$route meets tap-target, label and contrast guidelines', (
        tester,
      ) async {
        final handle = tester.ensureSemantics();
        final app = await TestApp.start(tester, seedDemo: true);
        app.go(route);
        await tester.pump();
        await settle(tester);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        handle.dispose();
      });
    }
  });
}
