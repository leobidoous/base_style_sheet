// Test Scenarios:
// 1. Verify custom_radio_tile colors in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/custom_radio_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('custom_radio_tile resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const CustomRadioTile(title: Text('Sistema'), value: ThemeMode.system),
      );
      expect(
        widgets
            .whereType<Container>()
            .map((c) => c.decoration)
            .whereType<BoxDecoration>()
            .first
            .border
            ?.top
            .color,
        brightness == Brightness.dark ? colors.outline : Colors.grey.shade300,
      );
    });
  }
}
