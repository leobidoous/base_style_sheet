// Test Scenarios: 1. Copy individual roles. 2. Interpolate branded surfaces.
import 'package:base_style_sheet/base_style_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final colors = ThemeData.dark().colorScheme;
  final brand = BrandTheme(
    foreground: colors.primary,
    background: colors.primaryContainer,
    card: colors.surfaceContainer,
  );

  test('copy preserves unchanged roles', () {
    final copy = brand.copyWith(foreground: colors.secondary);
    expect(copy.foreground, colors.secondary);
    expect(copy.background, brand.background);
    expect(copy.card, brand.card);
  });

  test('interpolates every role and handles absent theme', () {
    final end = brand.copyWith(
      foreground: colors.tertiary,
      background: colors.secondaryContainer,
      card: colors.surfaceContainerHigh,
    );
    final middle = brand.lerp(end, .5);
    expect(middle.foreground, Color.lerp(brand.foreground, end.foreground, .5));
    expect(middle.background, Color.lerp(brand.background, end.background, .5));
    expect(middle.card, Color.lerp(brand.card, end.card, .5));
    expect(brand.lerp(null, .5), same(brand));
  });
}
