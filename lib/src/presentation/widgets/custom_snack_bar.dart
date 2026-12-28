import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../base_style_sheet.dart';

enum SnackBarType { info, success, error }

class CustomSnackBar {
  static (Color, Color) _colors(ColorScheme colors, SnackBarType type) =>
      switch (type) {
        .info => (colors.inverseSurface, colors.onInverseSurface),
        .error => (colors.error, colors.onError),
        .success => (colors.primary, colors.onPrimary),
      };

  static void snackShowMessage({
    required BuildContext context,
    required String message,
    SnackBarType type = .info,
    Duration? duration,
    GlobalKey? key,
  }) {
    if (!context.mounted) return;
    final (background, foreground) = _colors(context.colorScheme, type);
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        key: key ?? ValueKey('SnackBar_${context.hashCode}'),
        content: Row(
          children: <Widget>[
            Icon(
              switch (type) {
                .info => Icons.info_rounded,
                .success => Icons.check_circle_outline_rounded,
                .error => Icons.error,
              },
              color: context.isDarkMode
                  ? foreground
                  : context.colorScheme.surface,
              size: AppFontSize.iconButton.value,
            ),
            Spacing.sm.horizontal,
            Expanded(
              child: Text(
                message,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.isDarkMode
                      ? foreground
                      : context.theme.scaffoldBackgroundColor,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 10,
              ),
            ),
          ],
        ),
        backgroundColor: !context.isDarkMode && type == .info
            ? context.colorScheme.secondary
            : background,
        duration: duration ?? const Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: context.theme.borderRadiusMD,
        ),
      ),
    );
  }

  static void toastShowMessage({
    required BuildContext context,
    required String message,
    SnackBarType type = .info,
    EdgeInsets? padding,
    TextStyle? style,
    Color? infoColor,
    Color? errorColor,
    Color? successColor,
    Duration? duration,
    bool showClose = true,
    GlobalKey? key,
  }) {
    if (!context.mounted) return;
    final colors = context.colorScheme;
    final (background, onBackground) = _colors(colors, type);
    final custom = switch (type) {
      .info => infoColor,
      .error => errorColor,
      .success => successColor,
    };
    final foreground =
        style?.color ??
        (!context.isDarkMode
            ? (type == .info ? Colors.black : Colors.white)
            : (custom == null
                  ? onBackground
                  : ThemeData.estimateBrightnessForColor(custom) ==
                        colors.brightness
                  ? colors.onSurface
                  : colors.surface));
    FToast().removeQueuedCustomToasts();
    FToast()
        .init(context)
        .showToast(
          isDismissible: true,
          gravity: .TOP,
          toastDuration: duration ?? const Duration(seconds: 5),
          positionedToastBuilder: (context, child, gravity) {
            return Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: padding ?? .all(Spacing.sm.value),
                  child: child,
                ),
              ),
            );
          },
          child: CustomCard(
            key: key ?? ValueKey('Toast_${context.hashCode}'),
            color:
                custom ??
                (context.isDarkMode
                    ? background
                    : switch (type) {
                        .info => const Color(0xFFF79009),
                        .error => const Color(0xFFB42318),
                        .success => const Color(0xFF027A48),
                      }),
            constraints: BoxConstraints(maxWidth: ScreenSizeType.phone.width),
            shaddow: [context.theme.shadowLightmodeLevel0],
            borderRadius: context.theme.borderRadiusSM,
            padding: .all(Spacing.sm.value),
            child: Row(
              children: <Widget>[
                Icon(
                  switch (type) {
                    .error => Icons.error,
                    .info => Icons.info_rounded,
                    .success => Icons.check_circle_outline_rounded,
                  },
                  size: AppFontSize.iconButton.value,
                  color: foreground,
                ),
                Spacing.xs.horizontal,
                Expanded(
                  child: Text(
                    message,
                    style: !context.isDarkMode && style != null
                        ? style
                        : (style ?? context.textTheme.bodyMedium)?.copyWith(
                            color: foreground,
                          ),
                  ),
                ),
                if (showClose) ...[
                  Spacing.xs.horizontal,
                  CustomButton.icon(
                    icon: Icons.close,
                    iconColor: foreground,
                    type: .noShape,
                    heightType: .small,
                    onPressed: FToast().removeQueuedCustomToasts,
                  ),
                ],
              ],
            ),
          ),
        );
  }
}
