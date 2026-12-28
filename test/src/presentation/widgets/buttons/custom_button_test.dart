// Test Scenarios:
// 1. Verify custom_button colors in light and dark themes.
// 2. Keep geometry, show the label beside the spinner and block taps.
// 3. Preserve destructive colors while the action is unavailable.
// 4. Dim an unavailable action in both themes.

import 'package:base_style_sheet/src/core/themes/spacing/spacing.dart';
import 'package:base_style_sheet/src/presentation/widgets/buttons/custom_button.dart';
import 'package:base_style_sheet/src/presentation/widgets/custom_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_sample.dart';

void main() {
  testWidgets('loading restores the original free and fixed widths', (
    tester,
  ) async {
    for (final width in [Spacing.xxl.value * 2, null]) {
      late Size size;
      for (final loading in [false, true]) {
        await pumpThemeSample(
          tester,
          ThemeData.dark(),
          SizedBox(
            width: width,
            child: CustomButton.text(text: 'Continuar', isLoading: loading),
          ),
        );
        final button = find.byType(ElevatedButton);
        if (!loading) {
          size = tester.getSize(button);
          continue;
        }
        expect(
          tester.getSize(button),
          Size(width ?? size.width + Spacing.lg.value, size.height),
        );
        final label = find.text('Continuar');
        final spinner = find.byType(CircularProgressIndicator);
        expect(
          tester.getTopRight(label).dx,
          lessThan(tester.getTopLeft(spinner).dx),
        );
        if (width == null) {
          expect(
            tester.getSize(spinner).width,
            tester.widget<Text>(label).style?.fontSize,
          );
        }
      }
    }
  });

  testWidgets('loading removes trailing and standalone icons', (tester) async {
    for (final button in [
      CustomButton.textIcon(icon: Icons.save, text: 'Salvar', isLoading: true),
      CustomButton.icon(icon: Icons.save, isLoading: true),
    ]) {
      await pumpThemeSample(tester, ThemeData.dark(), button);
      expect(find.byIcon(Icons.save), findsNothing);
      final progress = find.byType(CircularProgressIndicator);
      if (button.child is Row) {
        expect(
          tester.getTopRight(find.text('Salvar')).dx,
          lessThan(tester.getTopLeft(progress).dx),
        );
      } else {
        expect(
          tester.getCenter(progress),
          tester.getCenter(find.byType(ElevatedButton)),
        );
      }
    }
  });

  for (final brightness in Brightness.values) {
    testWidgets('custom_button resolves colors in $brightness', (tester) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        CustomButton.text(text: 'Continuar', onPressed: () {}),
      );
      expect(widgets.whereType<Text>().single.style?.color, colors.onPrimary);
    });

    testWidgets('disabled looks unavailable in $brightness', (tester) async {
      final widgets = await pumpThemeSample(
        tester,
        ThemeData(brightness: brightness),
        CustomButton.text(
          text: 'Enviar agora',
          isEnabled: false,
          onPressed: () {},
        ),
      );
      expect(widgets.whereType<Opacity>().first.opacity, .5);
    });

    testWidgets('destructive loading in $brightness', (tester) async {
      final theme = ThemeData(brightness: brightness);
      final colors = theme.colorScheme;
      final widgets = await pumpThemeSample(
        tester,
        theme,
        CustomButton.text(
          type: .background,
          text: 'Excluir',
          color: colors.error,
          textColor: colors.onError,
          isLoading: true,
          isEnabled: false,
        ),
      );
      if (brightness == Brightness.light) {
        final loader = widgets.whereType<CustomLoading>().single;
        expect(loader.primaryColor, isNull);
        expect(widgets.whereType<Opacity>().first.opacity, .5);
        return;
      }
      final spinner = widgets.whereType<CircularProgressIndicator>().single;
      final button = widgets.whereType<ElevatedButton>().single;
      expect(spinner.color, colors.onError);
      expect(spinner.backgroundColor?.a, isZero);
      expect(button.style?.backgroundColor?.resolve({.disabled}), colors.error);
      expect(widgets.whereType<Opacity>().first.opacity, 1);
    });

    for (final type in ButtonType.values) {
      testWidgets('loading $type in $brightness', (tester) async {
        final theme = ThemeData(brightness: brightness);
        final button = find.byKey(ThemeSampleKeys.sample);
        var taps = 0;

        Color? foreground;

        for (final (loading, expected) in [(false, 1), (true, 1), (false, 2)]) {
          final widgets = await pumpThemeSample(
            tester,
            theme,
            CustomButton.iconText(
              type: type,
              text: 'Salvar alterações',
              icon: Icons.save,
              isLoading: loading,
              onPressed: () => taps++,
            ),
          );
          final spinner = widgets.whereType<CircularProgressIndicator>();
          expect(
            find.byIcon(Icons.save),
            loading ? findsNothing : findsOneWidget,
          );
          if (loading) {
            expect(find.byIcon(Icons.save), findsNothing);
            if (brightness == Brightness.dark) {
              expect(spinner.single.color, foreground);
            } else {
              expect(find.byType(CustomLoading), findsOneWidget);
            }
            final progress = brightness == Brightness.dark
                ? find.byType(CircularProgressIndicator)
                : find.byType(CustomLoading);
            final label = find.text('Salvar alterações');
            expect(label, findsOneWidget);
            expect(
              tester.getTopRight(label).dx,
              lessThan(tester.getTopLeft(progress).dx),
            );
            expect(tester.getSemantics(button).label, 'Carregando');
            expect(
              widgets.whereType<ElevatedButton>().single.enabled,
              brightness == Brightness.light,
            );
          } else {
            expect(spinner, isEmpty);

            foreground = widgets.whereType<Text>().single.style?.color;
          }
          await tester.tap(button, warnIfMissed: !loading);
          await tester.pump();
          expect(taps, expected);
        }
      });
    }
  }
}
