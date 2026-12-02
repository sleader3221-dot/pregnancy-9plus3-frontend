import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Decodes every on-screen asset image so goldens show the artwork.
Future<void> precacheVisibleImages(WidgetTester tester) async {
  final images = find.byType(Image).evaluate().toList();
  await tester.runAsync(() async {
    for (final element in images) {
      await precacheImage((element.widget as Image).image, element);
    }
  });
  await tester.pumpAndSettle();
}
