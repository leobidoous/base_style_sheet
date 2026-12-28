// Test Scenarios: 1. Default surface. 2. Branded, explicit and selected fills.
import 'package:base_style_sheet/base_style_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  final base = ThemeData.dark();
  final scheme = base.colorScheme;
  final brand = BrandTheme(
    foreground: scheme.primaryFixedDim,
    background: scheme.primaryContainer,
    card: scheme.surfaceContainerHigh,
  );
  final branded = base.copyWith(extensions: [brand]);

  for (final (label, theme, color, selected, expected) in [
    ('default', base, null, false, scheme.surface),
    ('brand', branded, null, false, brand.card),
    ('explicit', branded, scheme.secondary, false, scheme.secondary),
    ('selected', branded, scheme.secondary, true, scheme.primary),
  ]) {
    testWidgets('card uses $label fill', (tester) async {
      final widgets = await pumpThemeSample(
        tester,
        theme,
        CustomCard(
          color: color,
          isSelected: selected,
          child: const SizedBox.shrink(),
        ),
      );
      final fills = widgets
          .whereType<DecoratedBox>()
          .map((box) => box.decoration)
          .whereType<BoxDecoration>()
          .map((decoration) => decoration.color);
      expect(fills, contains(expected));
    });
  }
}
