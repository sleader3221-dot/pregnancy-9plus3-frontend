// Pure Dart (no Flutter): shared by the app's tests and tool/check_content.dart.

/// Supported content languages. English is the source; others are drafts
/// until `translation_reviewed` is true.
const contentLanguages = ['en', 'kn', 'hi', 'ur'];

/// Per-language content files under assets/content.
const contentFolders = [
  'weeks',
  'shared_blocks',
  'warning_signs',
  'symptoms',
  'myths',
  'vaccines',
  'postnatal',
  'milestones',
];

/// Config files under assets/config.
const configFiles = [
  'uip_schedule.json',
  'anc_schedule.json',
  'bp_thresholds.json',
  'emergency.json',
];

const requiredSharedBlocks = [
  'food',
  'healthy_habits',
  'warning_signs_pregnancy',
  'reassurance',
  'myths',
  'movement_early',
  'movement_starting',
  'movement_monitor',
];

const warningListNames = ['pregnancy', 'postnatal_mother', 'newborn_child'];

/// Result of validating the content tree.
class ContentReport {
  final List<String> errors = [];

  /// Files or items still flagged `requires_clinician_review: true`.
  final List<String> unreviewed = [];

  /// Translations still flagged `translation_reviewed: false`.
  final List<String> untranslated = [];

  bool get ok => errors.isEmpty;
}

/// Validates every file. [files] maps a path relative to `assets/`
/// (e.g. `content/weeks/en.json`) to its decoded JSON.
ContentReport validateContent(Map<String, Object?> files) {
  final report = ContentReport();

  Map<String, Object?>? obj(String path) {
    final v = files[path];
    if (v == null) {
      report.errors.add('$path: missing');
      return null;
    }
    if (v is! Map<String, Object?>) {
      report.errors.add('$path: top level must be an object');
      return null;
    }
    if (v['version'] is! String) report.errors.add('$path: missing "version"');
    if (v['requires_clinician_review'] is! bool) {
      report.errors.add('$path: missing "requires_clinician_review"');
    } else if (v['requires_clinician_review'] == true) {
      report.unreviewed.add(path);
    }
    return v;
  }

  void nonEmptyString(String path, Object? v, String field) {
    if (v is! String || v.trim().isEmpty) {
      report.errors.add('$path: "$field" must be a non-empty string');
    }
  }

  // Per-language content.
  final languages = contentLanguages
      .where((l) => files.containsKey('content/weeks/$l.json'))
      .toList();
  if (!languages.contains('en')) {
    report.errors.add('content/weeks/en.json: English source missing');
  }
  for (final lang in languages) {
    for (final folder in contentFolders) {
      final path = 'content/$folder/$lang.json';
      final data = obj(path);
      if (data == null) continue;
      if (data['translation_reviewed'] == false) report.untranslated.add(path);
      switch (folder) {
        case 'weeks':
          _checkWeeks(path, data, report, nonEmptyString);
        case 'shared_blocks':
          final blocks = data['blocks'];
          if (blocks is! Map<String, Object?>) {
            report.errors.add('$path: "blocks" must be an object');
          } else {
            for (final key in requiredSharedBlocks) {
              nonEmptyString(path, blocks[key], 'blocks.$key');
            }
          }
          final tips = data['tips'];
          if (tips is! List<Object?> || tips.isEmpty) {
            report.errors.add('$path: "tips" must be a non-empty list');
          }
        case 'warning_signs':
          _checkWarnings(path, data, report, nonEmptyString);
        case 'vaccines':
          if (data['labels'] is! Map<String, Object?>) {
            report.errors.add('$path: "labels" must be an object');
          }
        default:
          break;
      }
    }
  }

  // Identical keys across languages.
  for (final folder in contentFolders) {
    final en = files['content/$folder/en.json'];
    if (en == null) continue;
    final enShape = _shape(en);
    for (final lang in languages.where((l) => l != 'en')) {
      final other = files['content/$folder/$lang.json'];
      if (other == null) continue;
      final diff = _shapeDiff(enShape, _shape(other));
      if (diff.isNotEmpty) {
        report.errors.add(
          'content/$folder/$lang.json: keys differ from en: '
          '${diff.take(5).join(', ')}',
        );
      }
    }
  }

  // Config.
  for (final file in configFiles) {
    final path = 'config/$file';
    final data = obj(path);
    if (data == null) continue;
    switch (file) {
      case 'uip_schedule.json':
        _checkUip(path, data, report, files);
      case 'emergency.json':
        nonEmptyString(path, data['emergency_number'], 'emergency_number');
      case 'bp_thresholds.json':
        for (final key in ['contact_clinic_today', 'urgent']) {
          final t = data[key];
          if (t is! Map<String, Object?> ||
              t['systolic_at_least'] is! int ||
              t['diastolic_at_least'] is! int) {
            report.errors.add('$path: "$key" needs integer thresholds');
          }
        }
      case 'anc_schedule.json':
        final items = data['items'];
        if (items is! List<Object?>) {
          report.errors.add('$path: "items" must be a list');
        } else {
          for (final i in items.whereType<Map<String, Object?>>()) {
            final s = i['startGestationDays'], e = i['endGestationDays'];
            if (s is! int || e is! int || e < s) {
              report.errors.add('$path: ${i['code']} has an invalid window');
            }
          }
        }
    }
  }
  return report;
}

void _checkWeeks(
  String path,
  Map<String, Object?> data,
  ContentReport report,
  void Function(String, Object?, String) nonEmpty,
) {
  final weeks = data['weeks'];
  if (weeks is! List<Object?>) {
    report.errors.add('$path: "weeks" must be a list');
    return;
  }
  final seen = <int>{};
  for (final w in weeks.whereType<Map<String, Object?>>()) {
    final n = w['week'];
    if (n is! int) {
      report.errors.add('$path: week without a number');
      continue;
    }
    seen.add(n);
    if (!const ['early', 'middle', 'late'].contains(w['stage'])) {
      report.errors.add('$path: week $n has an invalid stage');
    }
    for (final f in ['baby', 'body', 'checkups']) {
      nonEmpty(path, w[f], 'week $n.$f');
    }
  }
  for (var n = 1; n <= 40; n++) {
    if (!seen.contains(n)) report.errors.add('$path: week $n missing');
  }
}

void _checkWarnings(
  String path,
  Map<String, Object?> data,
  ContentReport report,
  void Function(String, Object?, String) nonEmpty,
) {
  final lists = data['lists'];
  if (lists is! Map<String, Object?>) {
    report.errors.add('$path: "lists" must be an object');
    return;
  }
  for (final name in warningListNames) {
    final list = lists[name];
    if (list is! Map<String, Object?>) {
      report.errors.add('$path: list "$name" missing');
      continue;
    }
    nonEmpty(path, list['title'], '$name.title');
    final items = list['items'];
    if (items is! List<Object?> || items.isEmpty) {
      report.errors.add('$path: list "$name" must not be empty');
      continue;
    }
    for (final i in items) {
      if (i is! Map<String, Object?>) {
        report.errors.add('$path: $name item must be an object');
        continue;
      }
      nonEmpty(path, i['code'], '$name.code');
      nonEmpty(path, i['text'], '$name.${i['code']}.text');
    }
  }
}

void _checkUip(
  String path,
  Map<String, Object?> data,
  ContentReport report,
  Map<String, Object?> files,
) {
  final doses = data['doses'];
  if (doses is! List<Object?> || doses.isEmpty) {
    report.errors.add('$path: "doses" must be a non-empty list');
    return;
  }
  final codes = <String>{};
  final labels =
      (files['content/vaccines/en.json'] as Map<String, Object?>?)?['labels']
          as Map<String, Object?>? ??
      const {};
  for (final d in doses.whereType<Map<String, Object?>>()) {
    final code = d['code'];
    if (code is! String) {
      report.errors.add('$path: dose without code');
      continue;
    }
    if (!codes.add(code)) report.errors.add('$path: duplicate code $code');
    final target = d['target'];
    if (target != 'child' && target != 'pregnancy') {
      report.errors.add('$path: $code has an invalid target');
    }
    final hasDue = target == 'pregnancy'
        ? d['dueGestationDays'] is int
        : d['dueAgeDays'] is int || d['dueAgeMonths'] is int;
    if (!hasDue) report.errors.add('$path: $code has no due age');
    if (d['endemicOnly'] is! bool) {
      report.errors.add('$path: $code needs "endemicOnly"');
    }
    if (!labels.containsKey(d['labelKey'])) {
      report.errors.add('$path: $code label ${d['labelKey']} not in vaccines');
    }
  }
  for (final d in doses.whereType<Map<String, Object?>>()) {
    final dep = d['dependsOn'];
    if (dep != null && !codes.contains(dep)) {
      report.errors.add('$path: ${d['code']} depends on unknown $dep');
    }
  }
}

/// A set of key paths ("a.b[].c") describing the JSON structure.
Set<String> _shape(Object? v, [String prefix = '']) {
  final out = <String>{};
  if (v is Map<String, Object?>) {
    for (final e in v.entries) {
      // Metadata may legitimately differ between languages.
      if (const ['translation_reviewed', 'source', '_todo'].contains(e.key)) {
        continue;
      }
      final p = prefix.isEmpty ? e.key : '$prefix.${e.key}';
      out
        ..add(p)
        ..addAll(_shape(e.value, p));
    }
  } else if (v is List<Object?>) {
    for (final item in v) {
      out.addAll(_shape(item, '$prefix[]'));
    }
  }
  return out;
}

List<String> _shapeDiff(Set<String> a, Set<String> b) => [
  ...a.difference(b).map((k) => '-$k'),
  ...b.difference(a).map((k) => '+$k'),
];
