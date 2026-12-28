// Test Scenarios:
// 1. Disabled content fades the same way in light and dark themes.
import 'package:base_style_sheet/base_style_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/theme_sample.dart';

void main() {
  for (final theme in [ThemeData.light(), ThemeData.dark()]) {
    testWidgets('disabled opacity in ${theme.brightness.name}', (tester) async {
      await pumpThemeSample(tester, theme, const SizedBox());
      final context = tester.element(find.byKey(ThemeSampleKeys.sample));
      expect(context.disabledOpacity, .5);
    });
  }
}
