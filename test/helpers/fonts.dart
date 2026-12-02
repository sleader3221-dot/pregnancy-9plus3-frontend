import 'dart:io';

import 'package:flutter/services.dart';

bool _loaded = false;

/// Loads the bundled fonts so golden images show real glyphs.
Future<void> loadAppFonts() async {
  if (_loaded) return;
  _loaded = true;
  const families = {
    'Poppins': [
      'Poppins-Regular',
      'Poppins-Medium',
      'Poppins-SemiBold',
      'Poppins-Bold',
    ],
    'NotoSans': ['NotoSans-Regular', 'NotoSans-SemiBold', 'NotoSans-Bold'],
    'NotoSansKannada': ['NotoSansKannada-Regular', 'NotoSansKannada-Bold'],
    'NotoSansDevanagari': [
      'NotoSansDevanagari-Regular',
      'NotoSansDevanagari-Bold',
    ],
    'NotoNaskhArabic': ['NotoNaskhArabic-Regular', 'NotoNaskhArabic-Bold'],
  };
  for (final entry in families.entries) {
    final loader = FontLoader(entry.key);
    for (final file in entry.value) {
      final bytes = File('assets/fonts/$file.ttf').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }
  // Material icons for goldens.
  final iconPath =
      '${_flutterRoot()}/bin/cache/artifacts/material_fonts/'
      'materialicons-regular.otf';
  if (File(iconPath).existsSync()) {
    final icons = FontLoader('MaterialIcons')
      ..addFont(
        Future.value(ByteData.sublistView(File(iconPath).readAsBytesSync())),
      );
    await icons.load();
  }
}

String _flutterRoot() =>
    Platform.environment['FLUTTER_ROOT'] ?? 'C:/src/flutter';
