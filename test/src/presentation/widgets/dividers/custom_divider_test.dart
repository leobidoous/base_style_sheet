// Test Scenarios:
// 1. Verify custom_divider colors in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/dividers/custom_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('custom_divider resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(
        brightness: brightness,
        dividerColor: Colors.teal,
      );
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const CustomDivider(),
      );
      expect(
        widgets.whereType<Divider>().single.color,
        brightness == Brightness.dark
            ? theme.dividerColor
            : Colors.grey.shade300,
      );
    });
  }
}
