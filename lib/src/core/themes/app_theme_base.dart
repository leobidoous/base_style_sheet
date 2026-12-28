import 'package:flutter/material.dart';

import 'responsive/responsive_extension.dart';

class AppThemeBase {
  static Color get divider => Colors.grey.shade300;
  static const Color inputBorder = Colors.grey;
  static const int designScreenWidth = 430;
  static const int designScreenHeight = 932;

  static String get primaryFontFamily => 'Poppins';
  static String get secodaryFontFamily => 'Inter';

  static double get lineHeightTight => 0.1;
  static double get lineHeightRegular => 1;
  static double get lineHeightMedium => 1.25;
  static double get lineHeightDistant => 1.5;
  static double get lineHeightSuperDistant => 2;

  static double get buttonHeight => 38.responsiveHeight;
  static double get buttonHeightSM => 32.responsiveHeight;
  static double get buttonHeightNM => 40.responsiveHeight;
  static double get buttonHeightMD => 48.responsiveHeight;
  static double get buttonHeightLG => 56.responsiveHeight;

  static BorderRadius get borderRadiusNone => .zero;
  static BorderRadius get borderRadiusXSM => .circular(4);
  static BorderRadius get borderRadiusSM => .circular(8);
  static BorderRadius get borderRadiusNM => .circular(12);
  static BorderRadius get borderRadiusMD => .circular(16);
  static BorderRadius get borderRadiusLG => .circular(24);
  static BorderRadius get borderRadiusXLG => .circular(32);

  static double get borderWidthSM => 1.5.responsiveWidth;
  static double get borderWidthXS => 1.responsiveWidth;

  static double get opacityLevelSemiopaque => 0.8;
  static double get opacityLevelIntense => 0.64;
  static double get opacityLevelMedium => 0.32;
  static double get opacityLevelLight => 0.16;
  static double get opacityLevelSemiTransparent => 0.08;

  static BoxShadow get shadowLightmodeLevel0 => BoxShadow(
    color: Color.fromRGBO(164, 176, 190, 0.1),
    blurRadius: 10,
    spreadRadius: .01,
    offset: .zero,
  );
  static BoxShadow get shadowLightmodeLevel1 => BoxShadow(
    color: Colors.grey.shade200,
    blurRadius: 8,
    spreadRadius: .01,
    offset: .zero,
  );
  static BoxShadow get shadowLightmodeLevel2 =>
      const BoxShadow(blurRadius: 24, offset: Offset(0, 8));
  static BoxShadow get shadowLightmodeLevel3 =>
      const BoxShadow(blurRadius: 32, offset: Offset(0, 16));
  static BoxShadow get shadowLightmodeLevel4 =>
      const BoxShadow(blurRadius: 18, offset: Offset(0, 16));
  static BoxShadow get shadowLightmodeLevel5 =>
      const BoxShadow(blurRadius: 8, offset: Offset(2, 0));
  static BoxShadow get shadowLightmodeLevel6 =>
      const BoxShadow(color: Color.fromRGBO(172, 186, 202, 0.035));

  static double get appBarHeight => 60.responsiveHeight;
  static double get customRadioCircleSize => 15.fontSize;
  static double get disclaimerIconSize => 18.fontSize;
}
