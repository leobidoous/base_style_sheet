import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import '../../../core/themes/app_theme_base.dart';
import '../../../core/themes/app_theme_factory.dart';
import '../../../core/themes/spacing/spacing.dart';
import '../../../core/themes/typography/typography_constants.dart';
import '../../extensions/build_context_extensions.dart';
import '../custom_loading.dart';

enum ButtonType { primary, secondary, tertiary, background, noShape }

enum ButtonHeightType { medium, normal, small }

class _EmptyChild extends StatelessWidget {
  const _EmptyChild();

  @override
  Widget build(BuildContext context) => SizedBox();
}

class CustomButton extends StatefulWidget {
  factory CustomButton.text({
    Color? color,
    Color? textColor,
    Color? borderColor,
    EdgeInsets? padding,
    bool isSafe = false,
    required String text,
    Alignment? alignment,
    TextStyle? textStyle,
    Function()? onPressed,
    bool isEnabled = true,
    bool isLoading = false,
    Decoration? decoration,
    BorderRadius? borderRadius,
    Color? loadingPrimaryColor,
    Color? loadingSecondaryColor,
    ButtonType type = .primary,
    ButtonHeightType heightType = .normal,
  }) {
    return CustomButton(
      type: type,
      color: color,
      isSafe: isSafe,
      alignment: alignment,
      onPressed: onPressed,
      isEnabled: isEnabled,
      isLoading: isLoading,
      decoration: decoration,
      heightType: heightType,
      borderColor: borderColor,
      borderRadius: borderRadius,
      loadingFontSize: textStyle?.fontSize,
      loadingPrimaryColor: loadingPrimaryColor,
      loadingForeground: textStyle?.color ?? textColor,
      loadingSecondaryColor: loadingSecondaryColor,
      padding: padding ?? .symmetric(horizontal: Spacing.xs.value),
      child: _textValue(
        text,
        type: type,
        textStyle: textStyle,
        textColor: textColor,
      ),
    );
  }

  factory CustomButton.icon({
    Color? color,
    Color? iconColor,
    Color? borderColor,
    bool isSafe = false,
    Alignment? alignment,
    bool isEnabled = true,
    Function()? onPressed,
    required IconData icon,
    bool isLoading = false,
    Decoration? decoration,
    BorderRadius? borderRadius,
    Color? loadingPrimaryColor,
    Color? loadingSecondaryColor,
    ButtonType type = .primary,
    EdgeInsets? padding = .zero,
    ButtonHeightType heightType = .normal,
  }) {
    return CustomButton(
      type: type,
      color: color,
      isSafe: isSafe,
      alignment: alignment,
      onPressed: onPressed,
      isEnabled: isEnabled,
      isLoading: isLoading,
      heightType: heightType,
      decoration: decoration,
      borderColor: borderColor,
      borderRadius: borderRadius,
      loadingPrimaryColor: loadingPrimaryColor,
      loadingForeground: iconColor,
      loadingSecondaryColor: loadingSecondaryColor,
      padding: padding ?? .symmetric(horizontal: Spacing.xs.value),
      child: isLoading
          ? _EmptyChild()
          : _iconValue(
              icon,
              type: type,
              iconColor: iconColor,
              heightType: heightType,
            ),
    );
  }

  factory CustomButton.child({
    Color? color,
    Color? borderColor,
    bool isSafe = false,
    Alignment? alignment,
    Function()? onPressed,
    required Widget child,
    bool isEnabled = true,
    bool isLoading = false,
    Decoration? decoration,
    Color? loadingPrimaryColor,
    BorderRadius? borderRadius,
    Color? loadingSecondaryColor,
    ButtonType type = .primary,
    EdgeInsets? padding = .zero,
    ButtonHeightType heightType = .normal,
  }) {
    return CustomButton(
      type: type,
      color: color,
      isSafe: isSafe,
      alignment: alignment,
      onPressed: onPressed,
      isEnabled: isEnabled,
      isLoading: isLoading,
      decoration: decoration,
      heightType: heightType,
      borderColor: borderColor,
      borderRadius: borderRadius,
      loadingPrimaryColor: loadingPrimaryColor,
      loadingSecondaryColor: loadingSecondaryColor,
      padding: padding ?? .symmetric(horizontal: Spacing.xs.value),
      child: child,
    );
  }

  factory CustomButton.iconText({
    Color? color,
    Color? iconColor,
    Color? textColor,
    Color? borderColor,
    bool isSafe = false,
    EdgeInsets? padding,
    required String text,
    Alignment? alignment,
    TextStyle? textStyle,
    Function()? onPressed,
    bool isEnabled = true,
    required IconData icon,
    bool isLoading = false,
    Decoration? decoration,
    BorderRadius? borderRadius,
    Color? loadingPrimaryColor,
    Color? loadingSecondaryColor,
    ButtonType type = .primary,
    ButtonHeightType heightType = .normal,
  }) {
    return CustomButton(
      type: type,
      alignment: alignment,
      onPressed: onPressed,
      isEnabled: isEnabled,
      isLoading: isLoading,
      heightType: heightType,
      decoration: decoration,
      borderColor: borderColor,
      borderRadius: borderRadius,
      padding: padding ?? .symmetric(horizontal: Spacing.xs.value),
      color: color,
      isSafe: isSafe,
      loadingFontSize: textStyle?.fontSize,
      loadingPrimaryColor: loadingPrimaryColor,
      loadingForeground: textStyle?.color ?? textColor,
      loadingSecondaryColor: loadingSecondaryColor,
      child: Row(
        mainAxisSize: .min,
        spacing: Spacing.xxs.value,
        mainAxisAlignment: .spaceBetween,
        children: [
          if (!isLoading)
            _iconValue(
              icon,
              type: type,
              iconColor: iconColor,
              heightType: heightType,
            ),
          Flexible(
            child: _textValue(
              text,
              type: type,
              textStyle: textStyle,
              textColor: textColor,
            ),
          ),
        ],
      ),
    );
  }

  factory CustomButton.textIcon({
    Color? color,
    Color? iconColor,
    Color? textColor,
    Color? borderColor,
    bool isSafe = false,
    EdgeInsets? padding,
    Alignment? alignment,
    TextStyle? textStyle,
    required String text,
    bool isEnabled = true,
    Function()? onPressed,
    bool isLoading = false,
    required IconData icon,
    Decoration? decoration,
    BorderRadius? borderRadius,
    Color? loadingPrimaryColor,
    Color? loadingSecondaryColor,
    ButtonType type = .primary,
    ButtonHeightType heightType = .normal,
  }) {
    return CustomButton(
      type: type,
      color: color,
      isSafe: isSafe,
      alignment: alignment,
      onPressed: onPressed,
      isEnabled: isEnabled,
      isLoading: isLoading,
      decoration: decoration,
      heightType: heightType,
      borderColor: borderColor,
      borderRadius: borderRadius,
      loadingFontSize: textStyle?.fontSize,
      loadingPrimaryColor: loadingPrimaryColor,
      loadingForeground: textStyle?.color ?? textColor,
      loadingSecondaryColor: loadingSecondaryColor,
      padding: padding ?? .symmetric(horizontal: Spacing.xs.value),
      child: Row(
        mainAxisSize: .min,
        spacing: Spacing.xxs.value,
        mainAxisAlignment: .spaceBetween,
        children: [
          Flexible(
            child: _textValue(
              text,
              type: type,
              textStyle: textStyle,
              textColor: textColor,
            ),
          ),
          if (!isLoading)
            _iconValue(
              icon,
              type: type,
              iconColor: iconColor,
              heightType: heightType,
            ),
        ],
      ),
    );
  }

  const CustomButton({
    super.key,
    this.color,
    this.alignment,
    this.decoration,
    this.borderColor,
    this.borderRadius,
    required this.child,
    this.isSafe = false,
    this.padding = .zero,
    this.type = .primary,
    this.isEnabled = true,
    this.isLoading = false,
    required this.onPressed,
    this.loadingFontSize,
    this.loadingForeground,
    this.loadingPrimaryColor,
    this.heightType = .normal,
    this.loadingSecondaryColor,
  }) : assert(
         color != null && type == .background || color == null,
         '[type] must be background',
       );

  final Color? color;
  final bool isSafe;
  final Widget child;
  final bool isEnabled;
  final bool isLoading;
  final ButtonType type;
  final Color? borderColor;
  final EdgeInsets padding;
  final Alignment? alignment;
  final Function()? onPressed;
  final Decoration? decoration;
  final double? loadingFontSize;
  final Color? loadingForeground;
  final Color? loadingPrimaryColor;
  final BorderRadius? borderRadius;
  final ButtonHeightType heightType;
  final Color? loadingSecondaryColor;

  @override
  State<CustomButton> createState() => _CustomButtonState();

  static Widget _iconValue(
    IconData iconData, {
    Color? iconColor,
    ButtonType type = .primary,
    ButtonHeightType heightType = .normal,
  }) {
    return Builder(
      builder: (context) {
        return Icon(
          iconData,
          size: switch (heightType) {
            .medium => AppFontSize.iconButton.value,
            .normal => AppFontSize.iconButton.value * .95,
            .small => AppFontSize.iconButton.value * .9,
          },
          color: iconColor ?? _color(context, type),
        );
      },
    );
  }

  static Color? _color(BuildContext context, ButtonType type) {
    switch (type) {
      case .background:
        return context.actionForeground;
      case .secondary:
        return context.colorScheme.onSecondary;
      case .tertiary:
        return context.colorScheme.onTertiary;
      case .primary:
        return context.colorScheme.onPrimary;
      default:
        return context.textTheme.bodyMedium?.color;
    }
  }

  static double _fontSize(ButtonHeightType heightType) {
    switch (heightType) {
      case .medium:
        return AppFontSize.bodyMedium.value;
      case .normal:
        return (AppFontSize.bodyMedium.value + AppFontSize.bodySmall.value) / 2;
      case .small:
        return AppFontSize.bodySmall.value;
    }
  }

  static Widget _textValue(
    String text, {
    Color? textColor,
    TextStyle? textStyle,
    ButtonType type = .primary,
    ButtonHeightType heightType = .normal,
  }) {
    return Builder(
      builder: (context) {
        return Column(
          mainAxisAlignment: .center,
          children: [
            AutoSizeText(
              text,
              maxLines: 1,
              textAlign: .center,
              overflow: .ellipsis,
              minFontSize: 8,
              style:
                  textStyle ??
                  context.textTheme.bodyMedium?.copyWith(
                    fontWeight: AppFontWeight.semiBold.value,
                    fontSize: _fontSize(heightType),
                    color: textColor ?? _color(context, type),
                  ),
            ),
          ],
        );
      },
    );
  }
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  late final _motion = _controller.drive(CurveTween(curve: Curves.easeInOut));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncMotion();
  }

  @override
  void didUpdateWidget(CustomButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isLoading != widget.isLoading) _syncMotion();
  }

  bool get _useAnimatedIndicator => context.isDarkMode;

  void _syncMotion() {
    if (!widget.isLoading || !_useAnimatedIndicator) {
      if (_hasLoaded) _controller.reset();
      return;
    }
    _hasLoaded = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = .5;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  bool _hasLoaded = false;

  @override
  void dispose() {
    if (_hasLoaded) _controller.dispose();
    super.dispose();
  }

  Size get _minimumSize {
    switch (widget.heightType) {
      case .medium:
        return Size(AppThemeBase.buttonHeightMD, AppThemeBase.buttonHeightMD);
      case .normal:
        return Size(AppThemeBase.buttonHeightNM, AppThemeBase.buttonHeightNM);
      case .small:
        return Size(AppThemeBase.buttonHeightSM, AppThemeBase.buttonHeightSM);
    }
  }

  Color get _surfaceTintColor {
    switch (widget.type) {
      case .primary:
        return context.colorScheme.surface.withValues(alpha: .1);
      case .secondary:
        return context.colorScheme.onSecondary.withValues(alpha: .1);
      case .background:
        return context.colorScheme.primary.withValues(alpha: .1);
      case .tertiary:
        return context.colorScheme.onTertiary.withValues(alpha: .1);
      case .noShape:
        return context.colorScheme.onSurface.withValues(alpha: .1);
    }
  }

  Color get _borderColor {
    if (widget.borderColor != null) return widget.borderColor!;

    switch (widget.type) {
      case .primary:
        return context.actionForeground;
      case .secondary:
        return context.colorScheme.secondary;
      case .background:
        return context.actionForeground;
      case .tertiary:
        return context.colorScheme.tertiary;
      case .noShape:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loading = widget.isLoading;
    final corners = widget.borderRadius ?? context.theme.borderRadiusNM;
    final radius = widget.isSafe
        ? BorderRadius.only(
            topLeft: corners.topLeft,
            topRight: corners.topRight,
          )
        : corners;
    final childStyle = switch (widget.child) {
      Text(:final style) => style,
      _ => null,
    };
    final ink =
        widget.loadingPrimaryColor ??
        widget.loadingForeground ??
        childStyle?.color ??
        CustomButton._color(context, widget.type) ??
        context.colorScheme.onSurface;
    final content = AnimatedSwitcher(
      duration: Durations.long2,
      child: Row(
        mainAxisSize: .min,
        spacing: Spacing.xs.value,
        children: [
          if (widget.child is! _EmptyChild) Flexible(child: widget.child),
          if (loading && !_useAnimatedIndicator)
            DecoratedBox(
              decoration: BoxDecoration(
                color: _surfaceTintColor,
                shape: .circle,
              ),
              child: Padding(
                padding: .all(Spacing.xs.value),
                child: CustomLoading(
                  secondaryColor: widget.loadingSecondaryColor,
                  primaryColor: widget.loadingPrimaryColor,
                  height: const Spacing(1).value,
                  width: const Spacing(1).value,
                ),
              ),
            )
          else if (loading)
            SizedBox.square(
              dimension: Spacing.md.value,
              child: Center(
                child: _ButtonIndicator(
                  ink: ink,
                  track: widget.loadingSecondaryColor,
                  motion: _motion,
                  fontSize:
                      widget.loadingFontSize ??
                      childStyle?.fontSize ??
                      CustomButton._fontSize(.normal),
                ),
              ),
            ),
        ],
      ),
    );
    return Semantics(
      container: loading,
      button: loading ? true : null,
      enabled: loading ? false : null,
      liveRegion: loading,
      excludeSemantics: loading,
      label: loading ? 'Carregando' : null,
      child: Opacity(
        opacity: widget.isEnabled || (loading && _useAnimatedIndicator)
            ? 1
            : context.disabledOpacity,
        child: AbsorbPointer(
          absorbing: widget.isLoading || !widget.isEnabled,
          child: ElevatedButton(
            onPressed: !loading
                ? widget.onPressed
                : context.isDarkMode || widget.onPressed == null
                ? null
                : () {},
            style: ButtonStyle(
              backgroundBuilder: (context, states, child) {
                return DecoratedBox(
                  decoration: widget.decoration ?? BoxDecoration(),
                  child: child,
                );
              },
              shape: .all(RoundedRectangleBorder(borderRadius: radius)),
              side: .all(
                BorderSide(
                  color: _borderColor,
                  width: context.brandTheme == null ? .5 : 1,
                ),
              ),
              elevation: .all(0),
              visualDensity: .compact,
              tapTargetSize: .shrinkWrap,
              padding: .all(widget.padding),
              minimumSize: .all(_minimumSize),
              overlayColor: .all(_surfaceTintColor),
              shadowColor: .all(Colors.transparent),
              backgroundColor: .all(_backgroundColor),
              surfaceTintColor: .all(_surfaceTintColor),
            ),
            clipBehavior: .antiAliasWithSaveLayer,
            child: SafeArea(
              top: false,
              left: false,
              right: false,
              bottom: widget.isSafe,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: _minimumSize.height,
                  minWidth: _minimumSize.width,
                ),
                child: widget.alignment == null
                    ? content
                    : Align(alignment: widget.alignment!, child: content),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color get _backgroundColor {
    if (widget.color != null) return widget.color!;
    switch (widget.type) {
      case .primary:
        return context.colorScheme.primary;
      case .secondary:
        return context.colorScheme.secondary;
      case .background:
        return context.colorScheme.surface;
      case .noShape:
        return Colors.transparent;
      case .tertiary:
        return context.colorScheme.tertiary;
    }
  }
}

class _ButtonIndicator extends StatelessWidget {
  const _ButtonIndicator({
    required this.ink,
    required this.track,
    required this.motion,
    required this.fontSize,
  });

  final Color ink;
  final Color? track;
  final Animation<double> motion;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final diameter = MediaQuery.textScalerOf(
      context,
    ).scale(fontSize).clamp(0.0, Spacing.md.value - Spacing.xxxs.value);
    return RotationTransition(
      turns: motion,
      child: SizedBox.square(
        dimension: diameter,
        child: CircularProgressIndicator(
          value: .72,
          strokeWidth: Spacing.xxxs.value,
          strokeCap: .round,
          color: ink,
          backgroundColor: track ?? Colors.transparent,
        ),
      ),
    );
  }
}
