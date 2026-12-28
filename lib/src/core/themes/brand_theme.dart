import 'package:flutter/material.dart';

@immutable
class BrandTheme extends ThemeExtension<BrandTheme> {
  const BrandTheme({
    required this.foreground,
    required this.background,
    required this.card,
  });

  final Color foreground;
  final Color background;
  final Color card;

  @override
  BrandTheme copyWith({Color? foreground, Color? background, Color? card}) {
    return BrandTheme(
      foreground: foreground ?? this.foreground,
      background: background ?? this.background,
      card: card ?? this.card,
    );
  }

  @override
  BrandTheme lerp(BrandTheme? other, double t) {
    if (other == null) return this;
    return BrandTheme(
      foreground: Color.lerp(foreground, other.foreground, t)!,
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
    );
  }
}
