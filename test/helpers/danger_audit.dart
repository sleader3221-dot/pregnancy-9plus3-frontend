import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pregnancy93/core/theme/semantic_colors.dart';
import 'package:pregnancy93/core/widgets/warning_widgets.dart';

/// Fails if the danger colour is used outside a [WarningSurface].
void expectDangerOnlyInWarningSurfaces(WidgetTester tester) {
  final context = tester.element(find.byType(Scaffold).first);
  final danger = SemanticColors.of(context).danger;
  final offenders = <String>[];
  for (final element in find.byWidgetPredicate((_) => true).evaluate()) {
    final w = element.widget;
    final colors = <Color?>[
      if (w is Icon) w.color,
      if (w is Text) w.style?.color,
      if (w is Material) w.color,
      if (w is Container) w.color,
      if (w is Container && w.decoration is BoxDecoration)
        (w.decoration! as BoxDecoration).color,
      if (w is ColoredBox) w.color,
    ];
    if (!colors.contains(danger)) continue;
    final inside =
        element.findAncestorWidgetOfExactType<WarningSurface>() != null ||
        w is WarningSurface;
    if (!inside) offenders.add(w.toStringShort());
  }
  expect(offenders, isEmpty, reason: 'danger colour outside warning widgets');
}
