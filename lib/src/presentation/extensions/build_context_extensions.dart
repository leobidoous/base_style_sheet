import 'package:flutter/material.dart';

import '../../core/themes/brand_theme.dart';

extension BuildContextExt on BuildContext {
  MediaQueryData get mediaQuery {
    return MediaQuery.of(this);
  }

  Size get kSize {
    return MediaQuery.sizeOf(this);
  }

  double get screenWidth {
    return mediaQuery.size.width;
  }

  double get screenHeight {
    return mediaQuery.size.height;
  }

  double fractionallyScreenWidth(double widthFactor) {
    assert(widthFactor > 0.0);

    return screenWidth * widthFactor;
  }

  double fractionallyScreenHeight(double heightFactor) {
    assert(heightFactor > 0.0);

    return screenHeight * heightFactor;
  }

  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  BrandTheme? get brandTheme => theme.extension<BrandTheme>();
  double get disabledOpacity => .5;
  Color get primaryForeground => brandTheme?.foreground ?? colorScheme.primary;
  Color get actionForeground =>
      brandTheme == null ? colorScheme.primary : colorScheme.primaryFixed;
  Color get brandBackground => brandTheme?.background ?? colorScheme.surface;
  Color get onBrandFill =>
      brandTheme == null ? colorScheme.surface : colorScheme.onPrimary;
  bool get isDarkMode => Theme.of(this).brightness != Brightness.light;
}
