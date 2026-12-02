import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/app.dart';

void main() {
  testWidgets('home opens warning signs from the app bar', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: NinePlusThreeApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Warning signs'));
    await tester.pump();
    expect(find.text('Warning signs'), findsWidgets);
  });
}
