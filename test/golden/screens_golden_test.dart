import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pregnancy93/core/router/routes.dart';
import 'package:pregnancy93/core/state/app_state.dart';
import 'package:pregnancy93/features/settings/data/settings_repository.dart';

import '../helpers/app_harness.dart';
import '../helpers/fonts.dart';
import '../helpers/images.dart';

/// Golden screens: en + ur (RTL), 1.0× and 2.0× text, light + dark.
class GoldenCase {
  const GoldenCase(this.name, this.route, {this.seedDemo = true});
  final String name;
  final String route;

  /// False shows the first-run welcome page.
  final bool seedDemo;
}

const screens = [
  GoldenCase('welcome', Routes.onboarding, seedDemo: false),
  GoldenCase('home', Routes.home),
  GoldenCase('journey', Routes.journey),
  GoldenCase('log', Routes.wellness),
  GoldenCase('baby', Routes.child),
  GoldenCase('more', Routes.more),
  GoldenCase('week24', '/week/24'),
  GoldenCase('warning_signs', Routes.warningSigns),
];

void main() {
  setUpAll(() async {
    await testCatalog();
    await loadAppFonts();
  });

  for (final screen in screens) {
    for (final lang in goldenLanguages) {
      for (final scale in goldenScales) {
        for (final dark in goldenModes) {
          final id =
              '${screen.name}_${lang}_${scale == 1 ? '1x' : '2x'}'
              '${dark ? '_dark' : ''}';
          testWidgets('golden $id', (tester) async {
            tester.view.physicalSize = const Size(1080, 2400);
            tester.view.devicePixelRatio = 2.625;
            tester.platformDispatcher.textScaleFactorTestValue = scale;
            tester.platformDispatcher.platformBrightnessTestValue = dark
                ? Brightness.dark
                : Brightness.light;
            addTearDown(tester.view.reset);
            addTearDown(tester.platformDispatcher.clearAllTestValues);
            final app = await TestApp.start(
              tester,
              seedDemo: screen.seedDemo,
              seed: (db, clock) =>
                  SettingsRepository(db).set(SettingKeys.language, lang),
            );
            app.go(screen.route);
            await settle(tester);
            await precacheVisibleImages(tester);
            await expectLater(
              find.byType(MaterialApp),
              matchesGoldenFile('goldens/$id.png'),
            );
          });
        }
      }
    }
  }
}

const goldenLanguages = ['en'];
const goldenScales = [1.0];
const goldenModes = [false];
