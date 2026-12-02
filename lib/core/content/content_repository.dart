import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_config.dart';
import 'content_models.dart';
import 'content_validator.dart';

/// All content and config, loaded once at start-up from bundled assets so
/// warning signs open instantly and offline (rule S2).
class ContentCatalog {
  const ContentCatalog({required this.config, required this.bundles});

  final AppConfig config;
  final Map<String, ContentBundle> bundles;

  /// Content for [language]; falls back to English.
  ContentBundle forLanguage(String language) =>
      bundles[language] ?? bundles['en']!;

  static Future<ContentCatalog> load(AssetBundle bundle) async {
    Future<Map<String, Object?>?> read(String path) async {
      try {
        return jsonDecode(await bundle.loadString(path))
            as Map<String, Object?>;
      } on FlutterError {
        return null; // Asset not bundled (a language not drafted yet).
      }
    }

    final config = <String, Map<String, Object?>>{};
    for (final file in configFiles) {
      config[file.replaceAll('.json', '')] = (await read(
        'assets/config/$file',
      ))!;
    }
    final english = <String, Map<String, Object?>>{};
    final bundles = <String, ContentBundle>{};
    for (final lang in contentLanguages) {
      final files = <String, Map<String, Object?>>{};
      for (final folder in contentFolders) {
        final data = await read('assets/content/$folder/$lang.json');
        if (data != null) files[folder] = data;
      }
      if (lang == 'en') english.addAll(files);
      if (files.isEmpty) continue;
      // Missing files in a draft language fall back to English.
      bundles[lang] = ContentBundle.fromJson(lang, {...english, ...files});
    }
    return ContentCatalog(config: AppConfig.fromJson(config), bundles: bundles);
  }
}

/// Overridden in main() with the catalog loaded before runApp.
final contentCatalogProvider = Provider<ContentCatalog>(
  (ref) => throw StateError('ContentCatalog not loaded'),
);
