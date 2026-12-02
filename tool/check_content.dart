// Validates assets/content and assets/config (rule S9).
//
//   dart run tool/check_content.dart            # release gate
//   dart run tool/check_content.dart --demo     # hackathon demo build
//   dart run -DDEMO_BUILD=true tool/check_content.dart
//
// Exits 1 on schema errors, or on unreviewed clinical content in a
// non-demo build unless the path is in tool/review_allowlist.json.
// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

import 'package:pregnancy93/core/content/content_validator.dart';

void main(List<String> args) {
  final demo =
      args.contains('--demo') || const bool.fromEnvironment('DEMO_BUILD');
  final files = <String, Object?>{};
  for (final root in ['assets/content', 'assets/config']) {
    final dir = Directory(root);
    if (!dir.existsSync()) continue;
    for (final f in dir.listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.json')) continue;
      final rel = f.path.replaceAll(r'\', '/').substring('assets/'.length);
      try {
        files[rel] = jsonDecode(f.readAsStringSync());
      } on FormatException catch (e) {
        print('ERROR $rel: invalid JSON (${e.message})');
        exitCode = 1;
      }
    }
  }
  final report = validateContent(files);
  for (final e in report.errors) {
    print('ERROR $e');
  }
  final allowFile = File('tool/review_allowlist.json');
  final allow = allowFile.existsSync()
      ? (jsonDecode(allowFile.readAsStringSync()) as List<Object?>)
            .cast<String>()
            .toSet()
      : <String>{};
  final blocking = report.unreviewed.where((p) => !allow.contains(p)).toList();
  print(
    '${files.length} files · ${report.errors.length} errors · '
    '${report.unreviewed.length} pending clinical review · '
    '${report.untranslated.length} translations pending review',
  );
  for (final p in report.unreviewed) {
    print('  pending review: $p');
  }
  if (!report.ok) exitCode = 1;
  if (blocking.isNotEmpty && !demo) {
    print(
      'FAIL: unreviewed clinical content blocks a release build. '
      'Review it, allow-list it in tool/review_allowlist.json, or build '
      'with DEMO_BUILD=true.',
    );
    exitCode = 1;
  } else if (blocking.isNotEmpty) {
    print('DEMO build: unreviewed content allowed (badges shown in app).');
  }
}
