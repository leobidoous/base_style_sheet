import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/themes/app_theme_base.dart';
import '../../extensions/build_context_extensions.dart';

class CustomShimmer extends StatelessWidget {
  const CustomShimmer({
    super.key,
    this.borderRadius,
    required this.height,
    this.width = double.infinity,
    this.baseColor,
    this.highlightColor,
  });

  final double width;
  final double height;
  final BorderRadiusGeometry? borderRadius;

  /// Sobrescreve as cores do tema, p.ex. para shimmer sobre cards escuros.
  final Color? baseColor;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final scheme = theme.colorScheme;
    final base =
        baseColor ??
        (context.isDarkMode
            ? scheme.surfaceContainerHigh
            : theme.cardColor.withValues(alpha: .5));
    return Shimmer.fromColors(
      baseColor: base,
      highlightColor:
          highlightColor ??
          (context.isDarkMode
              ? Color.lerp(base, scheme.outlineVariant, .2)!
              : theme.cardColor),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: borderRadius ?? AppThemeBase.borderRadiusXSM,
        ),
        child: SizedBox(width: width, height: height),
      ),
    );
  }
}
