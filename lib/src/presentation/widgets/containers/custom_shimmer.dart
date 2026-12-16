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
    // No dark o cardColor é igual ao fundo; usa cinzas um pouco mais claros
    // que a superfície para o esqueleto aparecer.
    final isDark = context.theme.brightness == .dark;
    return Shimmer.fromColors(
      highlightColor:
          highlightColor ??
          (isDark ? const Color(0xFF48484A) : context.theme.cardColor),
      baseColor:
          baseColor ??
          (isDark
              ? const Color(0xFF2C2C2E)
              : context.theme.cardColor.withValues(alpha: .5)),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          borderRadius: borderRadius ?? AppThemeBase.borderRadiusXSM,
        ),
        child: SizedBox(width: width, height: height),
      ),
    );
  }
}
