// Test Scenarios:
// 1. Verify custom_app_bar colors in light and dark themes.
// 2. Back arrow and title on a primary bar follow onPrimary only in dark.

import 'package:base_style_sheet/src/presentation/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('custom_app_bar resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const CustomAppBar(progress: .5),
      );
      expect(
        widgets.whereType<LinearProgressIndicator>().single.backgroundColor,
        brightness == Brightness.light
            ? Colors.grey.shade300
            : colors.surfaceContainerHighest,
      );
    });

    testWidgets('back arrow on a primary bar in $brightness', (tester) async {
      final theme = ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: brightness,
        ).copyWith(primary: Colors.deepPurple, onPrimary: Colors.white),
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            appBar: CustomAppBar(
              title: 'Title',
              backgroundColor: theme.colorScheme.primary,
              onBackTap: () {},
            ),
          ),
        ),
      );

      final expected = brightness == Brightness.dark ? Colors.white : null;
      final icon = tester.widget<Icon>(find.byIcon(Icons.chevron_left_rounded));
      final title = tester.widget<Text>(find.text('Title'));
      expect(icon.color, expected);
      expect(
        title.style?.color,
        expected ?? theme.textTheme.titleMedium?.color,
      );
    });
  }
}
