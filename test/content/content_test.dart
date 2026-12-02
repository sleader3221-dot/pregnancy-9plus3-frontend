import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/core/content/content_models.dart';
import 'package:pregnancy93/core/content/content_repository.dart';
import 'package:pregnancy93/core/content/content_validator.dart';

Map<String, Object?> loadAssetFiles() {
  final files = <String, Object?>{};
  for (final root in ['assets/content', 'assets/config']) {
    for (final f in Directory(
      root,
    ).listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.json')) continue;
      final rel = f.path.replaceAll(r'\', '/').substring('assets/'.length);
      files[rel] = jsonDecode(f.readAsStringSync());
    }
  }
  return files;
}

Object? deepCopy(Object? v) => jsonDecode(jsonEncode(v));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('bundled content', () {
    test('validates with zero errors', () {
      final report = validateContent(loadAssetFiles());
      expect(report.errors, isEmpty);
      expect(report.unreviewed, contains('config/uip_schedule.json'));
    });

    test('catalog loads every bundled file', () async {
      final catalog = await ContentCatalog.load(rootBundle);
      final en = catalog.forLanguage('en');
      expect(en.weeks, hasLength(40));
      expect(en.week(24).stage, 'middle');
      expect(en.week(42).week, 40, reason: 'weeks 41–42 clamp to week 40');
      expect(en.week(0).week, 1);
      expect(
        en.shared.block('movement_monitor'),
        contains('Do not wait until the next day'),
      );
      expect(en.warnings[WarningListKind.pregnancy].items, isNotEmpty);
      expect(
        en.warnings.listFor('nb_convulsions'),
        WarningListKind.newbornChild,
      );
      expect(en.warnings.listFor('unknown'), isNull);
      expect(en.warnings.allCodes, contains('preg_bleeding'));
      expect(en.vaccines.label('vaccine_bcg'), 'BCG');
      expect(en.vaccines.label('anc_anatomy_scan'), 'Detailed anatomy scan');
      expect(en.vaccines.label('missing'), 'missing');
      expect(en.pendingReview('weeks'), isTrue);
      expect(en.pendingReview('nope'), isTrue);
      expect(en.myths.items, isNotEmpty);
      expect(en.symptoms.common, isNotEmpty);
      expect(catalog.forLanguage('xx').language, 'en');
      expect(catalog.config.emergency.emergencyNumber, '108');
      expect(catalog.config.uip.byCode('penta2')!.dependsOn, 'penta1');
      expect(catalog.config.uip.byCode('nope'), isNull);
      expect(catalog.config.anc.items, hasLength(3));
      expect(catalog.config.bp.urgent.systolic, 160);
    });

    test('pregnancy weeks follow the PDF trimester headings', () async {
      final en = (await ContentCatalog.load(rootBundle)).forLanguage('en');
      expect(en.week(13).stage, 'early');
      expect(en.week(14).stage, 'middle');
      expect(en.week(27).stage, 'middle');
      expect(en.week(28).stage, 'late');
    });
  });

  group('validator catches', () {
    late Map<String, Object?> files;
    setUp(() => files = deepCopy(loadAssetFiles())! as Map<String, Object?>);

    Map<String, Object?> f(String p) => files[p]! as Map<String, Object?>;

    test('a missing week', () {
      (f('content/weeks/en.json')['weeks']! as List).removeAt(10);
      expect(
        validateContent(files).errors,
        contains(contains('week 11 missing')),
      );
    });

    test('an empty warning list', () {
      final lists = f('content/warning_signs/en.json')['lists']! as Map;
      (lists['newborn_child'] as Map)['items'] = <Object?>[];
      expect(
        validateContent(files).errors,
        contains(contains('"newborn_child" must not be empty')),
      );
    });

    test('a missing shared block', () {
      (f('content/shared_blocks/en.json')['blocks']! as Map).remove('food');
      expect(validateContent(files).errors, contains(contains('blocks.food')));
    });

    test('different keys between languages', () {
      final kn =
          deepCopy(files['content/myths/en.json'])! as Map<String, Object?>;
      kn['extra'] = 'x';
      for (final folder in contentFolders) {
        files['content/$folder/kn.json'] = deepCopy(
          files['content/$folder/en.json'],
        );
      }
      files['content/myths/kn.json'] = kn;
      expect(validateContent(files).errors, contains(contains('+extra')));
    });

    test('bad UIP dependencies and missing labels', () {
      final doses = f('config/uip_schedule.json')['doses']! as List;
      (doses[1] as Map)['dependsOn'] = 'ghost';
      (doses[2] as Map)['labelKey'] = 'vaccine_ghost';
      (doses[3] as Map).remove('dueAgeDays');
      (doses[4] as Map)['code'] = (doses[5] as Map)['code'];
      final errors = validateContent(files).errors;
      expect(errors, contains(contains('unknown ghost')));
      expect(errors, contains(contains('vaccine_ghost')));
      expect(errors, contains(contains('has no due age')));
      expect(errors, contains(contains('duplicate code')));
    });

    test('bad thresholds, anc windows, emergency number, missing file', () {
      f('config/bp_thresholds.json')['urgent'] = {'systolic_at_least': '160'};
      ((f('config/anc_schedule.json')['items']! as List).first
              as Map)['endGestationDays'] =
          1;
      f('config/emergency.json')['emergency_number'] = '';
      files.remove('content/myths/en.json');
      final errors = validateContent(files).errors;
      expect(errors, contains(contains('"urgent" needs integer')));
      expect(errors, contains(contains('invalid window')));
      expect(errors, contains(contains('emergency_number')));
      expect(errors, contains('content/myths/en.json: missing'));
    });

    test('missing review flags and versions', () {
      f('config/emergency.json')
        ..remove('requires_clinician_review')
        ..remove('version');
      final errors = validateContent(files).errors;
      expect(errors, contains(contains('missing "version"')));
      expect(errors, contains(contains('"requires_clinician_review"')));
    });
  });
}
