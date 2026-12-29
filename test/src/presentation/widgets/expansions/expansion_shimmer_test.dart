// Test Scenarios:
// 1. Verify expansion_shimmer colors in light and dark themes.

import 'package:base_style_sheet/base_style_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('expansion_shimmer resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const ExpansionShimmer(),
      );
      expect(
        widgets.whereType<CustomCard>().first.color,
        brightness == Brightness.light
            ? Colors.grey.withValues(alpha: .1)
            : colors.surfaceContainerLow,
      );
    });
  }
}
