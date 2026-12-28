// Test Scenarios:
// 1. Verify custom_input_field colors and keyboard in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/inputs/custom_input_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('custom_input_field resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const CustomInputField(),
      );
      expect(
        widgets.whereType<EditableText>().single.keyboardAppearance,
        brightness,
      );
      final decoration = widgets.whereType<TextField>().single.decoration!;
      expect(
        decoration.enabledBorder?.borderSide.color,
        brightness == Brightness.dark ? colors.outline : Colors.grey,
      );
      expect(
        decoration.focusedBorder?.borderSide.color,
        brightness == Brightness.dark ? colors.primary : Colors.grey,
      );
    });
  }
}
