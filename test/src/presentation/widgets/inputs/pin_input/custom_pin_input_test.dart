// Test Scenarios:
// 1. Verify custom_pin_input colors in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/inputs/pin_input/custom_pin_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('custom_pin_input resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const CustomPinField(
          initialValue: '7',
          hintText: '-',
          autofocus: false,
        ),
      );
      final labels = widgets.whereType<Text>().map((t) => t.style?.color);
      expect(
        labels,
        containsAll([
          brightness == Brightness.dark
              ? colors.onSurface
              : const Color(0xFF4E4B59),
          colors.onSurfaceVariant,
        ]),
      );
    });
  }
}
