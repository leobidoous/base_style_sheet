// Test Scenarios:
// 1. Verify tab_bar_item colors in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/tab_bar/tab_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('tab_bar_item resolves colors in $brightness', (tester) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const TabBarItem(title: 'Inscrições'),
      );
      expect(
        (widgets.whereType<AnimatedContainer>().single.decoration
                as BoxDecoration)
            .color,
        brightness == Brightness.light ? Colors.grey : colors.outline,
      );
    });
  }
}
