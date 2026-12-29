// Test Scenarios:
// 1. Verify dark surface tones and the original light card gradient.
// 2. Verify the caller colors replace the theme ones.

import 'package:base_style_sheet/src/presentation/widgets/containers/custom_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shimmer/shimmer.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('Loading bars on cards in $brightness', (tester) async {
      final theme = ThemeData(brightness: brightness);
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: const Scaffold(body: CustomShimmer(height: 16)),
        ),
      );
      final gradient =
          tester.widget<Shimmer>(find.byType(Shimmer)).gradient
              as LinearGradient;
      final dark = brightness == Brightness.dark;
      final scheme = theme.colorScheme;
      final base = dark
          ? scheme.surfaceContainerHigh
          : theme.cardColor.withValues(alpha: .5);
      final highlight = dark
          ? Color.lerp(base, scheme.outlineVariant, .2)!
          : theme.cardColor;
      expect(gradient.colors, [base, base, highlight, base, base]);
    });
  }

  testWidgets('Uses the colors given by the caller', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomShimmer(
            height: 16,
            baseColor: Colors.teal,
            highlightColor: Colors.amber,
          ),
        ),
      ),
    );
    final gradient =
        tester.widget<Shimmer>(find.byType(Shimmer)).gradient as LinearGradient;
    expect(gradient.colors[0], Colors.teal);
    expect(gradient.colors[2], Colors.amber);
  });
}
