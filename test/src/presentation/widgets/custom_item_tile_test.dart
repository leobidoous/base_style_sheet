// Test Scenarios:
// 1. Verify custom_item_tile colors in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/custom_item_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('custom_item_tile resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const CustomItemTile(title: 'Perfil'),
      );
      expect(
        widgets.whereType<Text>().single.style?.color,
        brightness == Brightness.light ? Colors.grey : colors.onSurfaceVariant,
      );
    });
  }
}
