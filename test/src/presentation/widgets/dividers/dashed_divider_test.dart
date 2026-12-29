// Test Scenarios:
// 1. Verify dashed_divider colors in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/dividers/dashed_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('dashed_divider resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const DashedDivider(),
      );
      final painter = widgets.whereType<CustomPaint>().single.painter!;
      expect(
        (Canvas canvas) => painter.paint(canvas, const Size.square(100)),
        paints..line(
          color: brightness == Brightness.light ? Colors.grey : colors.outline,
        ),
      );
    });
  }
}
