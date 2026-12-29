// Test Scenarios:
// 1. Verify custom_bottom_sheet colors in light and dark themes.

import 'package:base_style_sheet/src/presentation/widgets/bottom_sheets/custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

abstract final class ThemeSampleKeys {
  static const sample = ValueKey('customThemeSample');
  static const content = ValueKey('paymentContent');
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('custom_bottom_sheet resolves colors in $brightness', (
      tester,
    ) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Center(
              child: KeyedSubtree(
                key: ThemeSampleKeys.sample,
                child: const Text('Pagamento'),
              ),
            ),
          ),
        ),
      );
      final sample = find.byKey(ThemeSampleKeys.sample);
      CustomBottomSheet.show<void>(
        tester.element(sample),
        const Text('Confirmar pagamento', key: ThemeSampleKeys.content),
      );
      await tester.pumpAndSettle();
      final route = ModalRoute.of(
        tester.element(find.byKey(ThemeSampleKeys.content)),
      )!;
      expect(route.barrierColor, colors.scrim.withValues(alpha: .8));
    });
  }
}
