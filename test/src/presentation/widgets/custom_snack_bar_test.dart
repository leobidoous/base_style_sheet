// Test Scenarios:
// 1. Verify custom_snack_bar colors in light and dark themes.

import 'package:base_style_sheet/base_style_sheet.dart' show CustomCard;
import 'package:base_style_sheet/src/presentation/widgets/custom_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

abstract final class ThemeSampleKeys {
  static const sample = ValueKey('customThemeSample');
}

void main() {
  for (final brightness in Brightness.values) {
    for (final type in SnackBarType.values) {
      testWidgets('toast and snackbar $type in $brightness', (tester) async {
        final theme = ThemeData(brightness: brightness);
        final colors = theme.colorScheme;
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Scaffold(
              body: Center(
                child: KeyedSubtree(
                  key: ThemeSampleKeys.sample,
                  child: const Text('Inscrição'),
                ),
              ),
            ),
          ),
        );
        final sample = find.byKey(ThemeSampleKeys.sample);
        final key = GlobalKey();
        CustomSnackBar.toastShowMessage(
          context: tester.element(sample),
          key: key,
          message: 'Falha no pagamento',
          type: type,
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        final card = tester.widget<CustomCard>(find.byKey(key));
        final (background, foreground) = switch (type) {
          .info => (colors.inverseSurface, colors.onInverseSurface),
          .error => (colors.error, colors.onError),
          .success => (colors.primary, colors.onPrimary),
        };
        final light = brightness == Brightness.light;
        expect(
          card.color,
          light
              ? switch (type) {
                  .info => const Color(0xFFF79009),
                  .error => const Color(0xFFB42318),
                  .success => const Color(0xFF027A48),
                }
              : background,
        );
        final row = card.child as Row;
        expect(
          (row.children.first as Icon).color,
          light ? (type == .info ? Colors.black : Colors.white) : foreground,
        );
        await tester.pump(const Duration(seconds: 6));
        await tester.pumpAndSettle();
        final snackKey = GlobalKey();
        CustomSnackBar.snackShowMessage(
          context: tester.element(sample),
          key: snackKey,
          message: 'Situação do pagamento',
          type: type,
        );
        await tester.pumpAndSettle();
        final snack = tester.widget<SnackBar>(find.byKey(snackKey));
        expect(
          snack.backgroundColor,
          light && type == .info ? colors.secondary : background,
        );
        expect(
          ((snack.content as Row).children.first as Icon).color,
          light ? colors.surface : foreground,
        );
        await tester.pump(const Duration(seconds: 6));
        await tester.pumpAndSettle();
      });
    }
  }
}
