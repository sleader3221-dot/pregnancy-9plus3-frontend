import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pregnancy93/core/theme/app_colors.dart';
import 'package:pregnancy93/core/theme/app_theme.dart';
import 'package:pregnancy93/core/theme/semantic_colors.dart';
import 'package:pregnancy93/features/gallery/gallery_screen.dart';

import '../helpers/danger_audit.dart';
import '../helpers/fonts.dart';
import '../helpers/images.dart';
import '../helpers/pump_app.dart';

double contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  group('token contrast', () {
    for (final (name, theme) in [
      ('light', AppTheme.light()),
      ('dark', AppTheme.dark()),
    ]) {
      final s = theme.colorScheme;
      final sem = theme.extension<SemanticColors>()!;
      final body = <String, (Color, Color)>{
        'onSurface/surface': (s.onSurface, s.surface),
        'onSurfaceVariant/surface': (s.onSurfaceVariant, s.surface),
        'onSurfaceVariant/card': (s.onSurfaceVariant, sem.cardSurface),
        'primary/surface': (s.primary, s.surface),
        'primary/card': (s.primary, sem.cardSurface),
        'onPrimary/primary': (s.onPrimary, s.primary),
        'onSecondary/secondary': (s.onSecondary, s.secondary),
        'onTertiary/tertiary': (s.onTertiary, s.tertiary),
        'onError/error': (s.onError, s.error),
        'error/card': (s.error, sem.cardSurface),
        'ink/surface': (sem.ink, s.surface),
        'muted/surface': (sem.muted, s.surface),
        'onStage/pregnancy': (sem.onStage, sem.stagePregnancy),
        'onStage/birth': (sem.onStage, sem.stageBirth),
        'onStage/infant': (sem.onStage, sem.stageInfant),
        'onStage/toddler': (sem.onStage, sem.stageToddler),
        'overline/pregnancy': (sem.overlineOnStage, sem.stagePregnancy),
        'overline/birth': (sem.overlineOnStage, sem.stageBirth),
        'overline/infant': (sem.overlineOnStage, sem.stageInfant),
        'overline/toddler': (sem.overlineOnStage, sem.stageToddler),
        'onDanger/danger': (sem.onDanger, sem.danger),
        'danger/dangerContainer': (sem.danger, sem.dangerContainer),
        'onDangerContainer/dangerContainer': (
          sem.onDangerContainer,
          sem.dangerContainer,
        ),
        'danger/surface': (sem.danger, s.surface),
        'onCaution/caution': (sem.onCaution, sem.caution),
      };
      for (final (i, t) in sem.tiles.indexed) {
        body['onStage/tile$i'] = (sem.onStage, t.background);
        body['brandOnTint/tile$i'] = (sem.brandOnTint, t.background);
      }
      body['onHero/heroStart'] = (sem.onHero, sem.heroGradient.first);
      body['onHero/heroMid'] = (sem.onHero, sem.heroGradient[1]);
      body['onHero/profile'] = (sem.onHero, sem.profileGradient.first);
      body['onHero/brand'] = (sem.onHero, sem.brand);
      body['gold/urgent'] = (sem.gold, sem.urgentSurface);
      for (final e in body.entries) {
        test('$name ${e.key} ≥ 4.5:1', () {
          expect(contrast(e.value.$1, e.value.$2), greaterThanOrEqualTo(4.5));
        });
      }
      test('$name icons: deck teal ≥ 3:1 on surface', () {
        expect(contrast(AppColors.primary, s.surface), greaterThanOrEqualTo(3));
      });
      test('$name icons: tile accents ≥ 3:1 on their tile', () {
        for (final t in sem.tiles) {
          expect(contrast(t.accent, t.background), greaterThanOrEqualTo(3));
        }
      });
    }

    test('danger is distinct from every other role', () {
      final s = AppTheme.light().colorScheme;
      for (final c in [s.primary, s.secondary, s.tertiary, s.error]) {
        expect(c, isNot(AppColors.danger));
      }
    });
  });

  group('gallery', () {
    testWidgets('danger colour only inside warning widgets', (tester) async {
      await pumpScreen(tester, const GalleryScreen());
      expectDangerOnlyInWarningSurfaces(tester);
    });

    testWidgets('tap targets and labels meet guidelines', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpScreen(tester, const GalleryScreen());
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });

    testWidgets('golden', (tester) async {
      await loadAppFonts();
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.reset);
      await pumpScreen(tester, const GalleryScreen());
      await precacheVisibleImages(tester);
      await expectLater(
        find.byType(GalleryScreen),
        matchesGoldenFile('goldens/gallery_light.png'),
      );
    });
  });
}
