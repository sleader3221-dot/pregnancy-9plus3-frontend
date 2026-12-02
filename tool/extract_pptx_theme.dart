// Extracts the colour palette and fonts from the Phase-1 deck.
//
// Usage: dart run tool/extract_pptx_theme.dart [path/to/deck.pptx]
//
// Writes design/tokens.json and lib/core/theme/app_colors.dart.
// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

const _defaultDeck =
    'design/source/Pregnancy_9plus3_HealthHack_Phase1_Presentation.pptx';

/// Danger colour: the deck has no red, so the spec's fallback is used.
/// It is reserved for warning signs only.
const _danger = 'C62828';

void main(List<String> args) {
  final path = args.isEmpty ? _defaultDeck : args.first;
  final file = File(path);
  if (!file.existsSync()) {
    stderr.writeln('Deck not found: $path');
    exit(2);
  }
  final archive = ZipDecoder().decodeBytes(file.readAsBytesSync());
  String read(String name) =>
      utf8.decode(archive.findFile(name)!.content as List<int>);

  // 1. Theme colour scheme and fonts.
  final themeXml = XmlDocument.parse(read('ppt/theme/theme1.xml'));
  final scheme = <String, String>{};
  final clr = themeXml.findAllElements('a:clrScheme').first;
  for (final child in clr.childElements) {
    final rgb = child.findAllElements('a:srgbClr').firstOrNull;
    final sys = child.findAllElements('a:sysClr').firstOrNull;
    scheme[child.localName] =
        (rgb?.getAttribute('val') ?? sys?.getAttribute('lastClr'))!
            .toUpperCase();
  }

  // 2. Every colour and font used on the slides.
  final slideNames =
      archive.files
          .map((f) => f.name)
          .where((n) => RegExp(r'^ppt/slides/slide\d+\.xml$').hasMatch(n))
          .toList()
        ..sort((a, b) => _slideNo(a).compareTo(_slideNo(b)));
  final counts = <String, int>{};
  final textCounts = <String, int>{};
  final fillCounts = <String, int>{};
  final fonts = <String, int>{};
  final fullSlideFills = <String, int>{};
  List<String> stageTints = [];

  for (final name in slideNames) {
    final doc = XmlDocument.parse(read(name));
    for (final c in doc.findAllElements('a:srgbClr')) {
      final v = c.getAttribute('val')!.toUpperCase();
      counts[v] = (counts[v] ?? 0) + 1;
    }
    for (final f in doc.findAllElements('a:latin')) {
      final t = f.getAttribute('typeface')!;
      fonts[t] = (fonts[t] ?? 0) + 1;
    }
    for (final run in [
      ...doc.findAllElements('a:defRPr'),
      ...doc.findAllElements('a:rPr'),
    ]) {
      final c = run.findAllElements('a:srgbClr').firstOrNull;
      if (c != null) {
        final v = c.getAttribute('val')!.toUpperCase();
        textCounts[v] = (textCounts[v] ?? 0) + 1;
      }
    }
    final shapes = doc.findAllElements('p:sp').toList();
    for (final sp in shapes) {
      final spPr = sp.findElements('p:spPr').firstOrNull;
      final fill = spPr
          ?.findElements('a:solidFill')
          .firstOrNull
          ?.findElements('a:srgbClr')
          .firstOrNull
          ?.getAttribute('val')
          ?.toUpperCase();
      if (fill == null) continue;
      fillCounts[fill] = (fillCounts[fill] ?? 0) + 1;
      final ext = spPr!.findAllElements('a:ext').firstOrNull;
      final cx = int.tryParse(ext?.getAttribute('cx') ?? '') ?? 0;
      if (cx >= 12000000) {
        // Full-width slide rectangle: a slide background.
        fullSlideFills[fill] = (fullSlideFills[fill] ?? 0) + 1;
      }
    }
    // The "9 + 3 journey" slide defines the four stage colours, left to right.
    final text = doc.findAllElements('a:t').map((t) => t.innerText).join(' ');
    if (text.contains('9 + 3 journey')) {
      final cards = <(int, String)>[];
      for (final sp in shapes) {
        final geom = sp.findAllElements('a:prstGeom').firstOrNull;
        if (geom?.getAttribute('prst') != 'roundRect') continue;
        final fill = sp
            .findElements('p:spPr')
            .first
            .findElements('a:solidFill')
            .firstOrNull
            ?.findElements('a:srgbClr')
            .firstOrNull
            ?.getAttribute('val');
        final off = sp.findAllElements('a:off').first;
        if (fill != null) {
          cards.add((int.parse(off.getAttribute('x')!), fill.toUpperCase()));
        }
      }
      cards.sort((a, b) => a.$1.compareTo(b.$1));
      stageTints = cards.map((c) => c.$2).toList();
    }
  }

  // 3. Assign roles.
  final background = fullSlideFills.isEmpty
      ? 'FFFFFF'
      : _sorted(fullSlideFills).first;
  final textSorted = _sorted(textCounts);
  final darkText = textSorted.where((c) => _lum(c) < 0.05).toList();
  final ink = darkText.reduce((a, b) => _lum(a) <= _lum(b) ? a : b);
  final body = _sorted({
    for (final c in counts.keys)
      if (_lum(c) < 0.05) c: counts[c]!,
  }).first;
  final muted = textSorted.firstWhere(
    (c) => _lum(c) >= 0.05 && _lum(c) < 0.3 && _sat(c) < 0.25,
  );
  final accents = _sorted({
    for (final c in counts.keys)
      if (_sat(c) > 0.4 && _lum(c) > 0.1 && _lum(c) < 0.6) c: counts[c]!,
  });
  final tints = _sorted({
    for (final c in fillCounts.keys)
      if (_lum(c) > 0.75 && c != 'FFFFFF' && c != background) c: fillCounts[c]!,
  });
  final dangerContainer = tints.firstWhere(
    (c) => _hue(c) < 20 || _hue(c) > 340,
    orElse: () => 'FFE7E2',
  );

  final primary = accents[0];
  final secondary = accents.length > 1 ? accents[1] : primary;
  final tertiary = accents.length > 2 ? accents[2] : secondary;
  final contrastTargets = [background, 'FFFFFF', ...tints];
  final primaryAccessible = _accessible(primary, contrastTargets);
  final secondaryAccessible = _accessible(secondary, contrastTargets);
  final tertiaryAccessible = _accessible(tertiary, contrastTargets);
  final mutedAccessible = _accessible(muted, contrastTargets);

  final tokens = {
    'source': path.replaceAll(r'\', '/'),
    'themeScheme': scheme,
    'fonts': fonts,
    'colourCounts': Map.fromEntries(
      _sorted(counts).map((c) => MapEntry(c, counts[c])),
    ),
    'roles': {
      'primary': primary,
      'secondary': secondary,
      'tertiary': tertiary,
      'surface': background,
      'onSurface': body,
      'ink': ink,
      'muted': muted,
      'primaryAccessible': primaryAccessible,
      'secondaryAccessible': secondaryAccessible,
      'tertiaryAccessible': tertiaryAccessible,
      'mutedAccessible': mutedAccessible,
      'danger': _danger,
      'dangerContainer': dangerContainer,
      'stagePregnancy': stageTints.elementAtOrNull(0),
      'stageBirth': stageTints.elementAtOrNull(1),
      'stageInfant': stageTints.elementAtOrNull(2),
      'stageToddler': stageTints.elementAtOrNull(3),
      'tints': tints,
    },
  };
  Directory('design').createSync(recursive: true);
  File('design/tokens.json')
      .writeAsStringSync(const JsonEncoder.withIndent('  ').convert(tokens));

  final roles = tokens['roles']! as Map<String, Object?>;
  final out = StringBuffer()
    ..writeln('// GENERATED by tool/extract_pptx_theme.dart — do not edit.')
    ..writeln('// Source: ${tokens['source']}')
    ..writeln("import 'package:material_ui/material_ui.dart';")
    ..writeln()
    ..writeln('/// Exact colours extracted from the Phase-1 deck.')
    ..writeln('abstract final class AppColors {');
  void line(String name, String hex, String doc) {
    out
      ..writeln('  /// $doc')
      ..writeln('  static const $name = Color(0xFF$hex);');
  }

  line('primary', primary, 'Most-used deck accent (teal).');
  line('secondary', secondary, 'Second deck accent (coral).');
  line('tertiary', tertiary, 'Third deck accent (amber).');
  line('surface', background, 'Deck slide background.');
  line('onSurface', body, 'Deck body text.');
  line('ink', ink, 'Deck headline / darkest text.');
  line('muted', muted, 'Deck secondary text.');
  line('white', 'FFFFFF', 'Card surface on the deck mock-ups.');
  line(
    'primaryAccessible',
    primaryAccessible,
    'Primary darkened until body text reaches 4.5:1 on every deck tint.',
  );
  line(
    'secondaryAccessible',
    secondaryAccessible,
    'Secondary darkened until body text reaches 4.5:1 on every deck tint.',
  );
  line(
    'tertiaryAccessible',
    tertiaryAccessible,
    'Tertiary darkened to 4.5:1 (form errors — never the danger red).',
  );
  line(
    'mutedAccessible',
    mutedAccessible,
    'Muted text darkened until it reaches 4.5:1 on every deck tint.',
  );
  line('danger', _danger, 'Warning signs ONLY — never decorative.');
  line('dangerContainer', dangerContainer, 'Deck warning-card background.');
  line('caution', 'F9A825', 'Overdue reminders (always with icon + text).');
  // Dark-mode tones derived from the deck navy (not on the slides).
  line('inkRaised', _lighten(ink, 0.06), 'Dark mode: raised card on ink.');
  line('dangerOnDark', 'EF5350', 'Dark mode danger: 4.5:1 on ink.');
  line('dangerContainerDark', '3A0F12', 'Dark mode warning-card surface.');
  line('primaryOnDark', '3DBDB4', 'Dark mode primary: 4.5:1 on raised ink.');
  line('mutedOnDark', 'B4BEC9', 'Dark mode secondary text.');
  final stageNames = ['Pregnancy', 'Birth', 'Infant', 'Toddler'];
  for (var i = 0; i < stageNames.length; i++) {
    final hex = stageTints.elementAtOrNull(i) ?? tints[i % tints.length];
    line('stage${stageNames[i]}', hex, '${stageNames[i]} stage card tint.');
  }
  out.writeln('}');
  File('lib/core/theme/app_colors.dart').writeAsStringSync(out.toString());

  print('Fonts: $fonts');
  print('Roles: ${jsonEncode(roles)}');
}

int _slideNo(String name) =>
    int.parse(RegExp(r'slide(\d+)\.xml').firstMatch(name)!.group(1)!);

List<String> _sorted(Map<String, int> m) =>
    m.keys.toList()..sort((a, b) => m[b]!.compareTo(m[a]!));

List<double> _rgb(String hex) => [
  for (var i = 0; i < 6; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16) / 255,
];

double _lum(String hex) {
  final c = _rgb(hex)
      .map(
        (x) => x <= 0.03928
            ? x / 12.92
            : math.pow((x + 0.055) / 1.055, 2.4).toDouble(),
      )
      .toList();
  return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2];
}

double _contrast(String a, String b) {
  final la = _lum(a), lb = _lum(b);
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

(double, double, double) _hsl(String hex) {
  final c = _rgb(hex);
  final mx = c.reduce(math.max), mn = c.reduce(math.min);
  final l = (mx + mn) / 2;
  if (mx == mn) return (0, 0, l);
  final d = mx - mn;
  final s = l > 0.5 ? d / (2 - mx - mn) : d / (mx + mn);
  double h;
  if (mx == c[0]) {
    h = (c[1] - c[2]) / d + (c[1] < c[2] ? 6 : 0);
  } else if (mx == c[1]) {
    h = (c[2] - c[0]) / d + 2;
  } else {
    h = (c[0] - c[1]) / d + 4;
  }
  return (h * 60, s, l);
}

double _sat(String hex) => _hsl(hex).$2;
double _hue(String hex) => _hsl(hex).$1;

String _fromHsl(double h, double s, double l) {
  double f(int n) {
    final k = (n + h / 30) % 12;
    final a = s * math.min(l, 1 - l);
    return l - a * math.max(-1, math.min(math.min(k - 3, 9 - k), 1));
  }

  String hx(double v) =>
      (v * 255).round().clamp(0, 255).toRadixString(16).padLeft(2, '0');
  return '${hx(f(0))}${hx(f(8))}${hx(f(4))}'.toUpperCase();
}

String _lighten(String hex, double amount) {
  final (h, s, l) = _hsl(hex);
  return _fromHsl(h, s, math.min(1, l + amount));
}

/// Darkens [hex] (same hue and saturation) until it reaches 4.5:1 against
/// every colour in [backgrounds].
String _accessible(String hex, List<String> backgrounds) {
  final (h, s, l0) = _hsl(hex);
  var l = l0;
  var candidate = hex;
  while (backgrounds.any((b) => _contrast(candidate, b) < 4.5) && l > 0.05) {
    l -= 0.005;
    candidate = _fromHsl(h, s, l);
  }
  return candidate;
}
