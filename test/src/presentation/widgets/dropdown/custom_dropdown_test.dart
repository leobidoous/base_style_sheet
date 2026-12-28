// Test Scenarios:
// 1. Verify custom_dropdown colors in light and dark themes.

import 'dart:async';

import 'package:base_style_sheet/src/presentation/controllers/paged_list_controller.dart';
import 'package:base_style_sheet/src/presentation/widgets/dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('First page loading feedback in $brightness', (tester) async {
      final controller =
          PagedListController<dynamic, CustomDropdownItem<String>>();
      final pending = Completer<List<CustomDropdownItem<String>>>();
      controller.setListener(
        ({required int pageKey, int? pageSize}) => pending.future,
      );
      addTearDown(controller.dispose);
      await pumpThemeSample(
        tester,
        ThemeData(brightness: brightness),
        CustomDropdown<String>(listController: controller),
      );
      await tester.tap(find.byType(CustomDropdown<String>));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(
        find.text('Buscando...'),
        brightness == Brightness.dark ? findsOneWidget : findsNothing,
      );
      pending.complete([]);
      await tester.pumpAndSettle();
    });
    testWidgets('custom_dropdown resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        const CustomDropdown<String>(),
      );
      expect(
        widgets
            .whereType<DecoratedBox>()
            .map((c) => c.decoration)
            .whereType<BoxDecoration>()
            .map((d) => d.border?.top.color),
        contains(brightness == Brightness.dark ? colors.outline : Colors.grey),
      );
    });
  }
}
