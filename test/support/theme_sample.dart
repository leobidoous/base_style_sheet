import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

abstract final class ThemeSampleKeys {
  static const sample = ValueKey('themeSample');
}

Future<List<Widget>> pumpThemeSample(
  WidgetTester tester,
  ThemeData theme,
  Widget child,
) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      home: Scaffold(
        body: Center(
          child: KeyedSubtree(key: ThemeSampleKeys.sample, child: child),
        ),
      ),
    ),
  );
  final widgets = <Widget>[];
  void collect(Element element) {
    widgets.add(element.widget);
    element.visitChildren(collect);
  }

  collect(tester.element(find.byKey(ThemeSampleKeys.sample)));
  return widgets;
}
