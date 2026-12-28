// Test Scenarios:
// 1. Verify custom_request_error colors in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/errors/custom_request_error.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('custom_request_error resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const CustomRequestError(message: 'Falha ao consultar inscrição'),
      );
      expect(
        widgets.whereType<SelectableText>().single.style?.color,
        brightness == Brightness.light ? Colors.grey : colors.onSurfaceVariant,
      );
    });
  }
}
