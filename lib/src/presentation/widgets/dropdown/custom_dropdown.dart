import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/themes/app_theme_base.dart';
import '../../../core/themes/app_theme_factory.dart';
import '../../../core/themes/spacing/spacing.dart';
import '../../../core/themes/typography/typography_constants.dart';
import '../../../domain/enums/screen_size_type.dart';
import '../../controllers/paged_list_controller.dart';
import '../../extensions/build_context_extensions.dart';
import '../buttons/custom_button.dart';
import '../containers/custom_card.dart';
import '../containers/custom_shimmer.dart';
import '../custom_loading.dart';
import '../custom_scroll_content.dart';
import '../dividers/custom_divider.dart';
import '../empties/list_empty.dart';
import '../errors/custom_request_error.dart';
import '../inputs/custom_input_field.dart';
import '../inputs/input_label.dart';
import '../paged_list/paged_list_view.dart';

part 'dropdown_builder.dart';
part 'dropdown_hint_child.dart';
part 'dropdrown_list.dart';

enum DropdownHeightType { medium, normal, small }

class CustomDropdownItem<T> {
  const CustomDropdownItem({
    this.item,
    required this.value,
    required this.label,
  });

  final T value;
  final String label;
  final Widget? item;

  CustomDropdownItem<T> copyWith({String? label}) {
    return CustomDropdownItem(value: value, label: label ?? this.label);
  }
}

class CustomDropdown<T> extends StatefulWidget {
  const CustomDropdown({
    super.key,
    this.icon,
    this.onClear,
    this.onChanged,
    this.prefixIcon,
    this.itemStyle,
    this.maxHeight,
    this.validator,
    this.value = '',
    this.validators,
    this.inputLabel,
    this.listPadding,
    this.borderRadius,
    this.childPadding,
    this.boxDecoration,
    this.boxConstraints,
    this.listController,
    this.verticalSpacing,
    this.items = const [],
    this.placeholder = '',
    this.isEnabled = true,
    this.readOnly = false,
    this.itemSelectedStyle,
    this.isLoading = false,
    this.canSearch = false,
    this.isExpanded = true,
    this.heightType = .medium,
    this.autovalidateMode = .disabled,
  });
  final Widget? icon;
  final String value;
  final bool readOnly;
  final bool isLoading;
  final bool isEnabled;
  final bool canSearch;
  final bool isExpanded;
  final double? maxHeight;
  final Widget? prefixIcon;
  final String placeholder;
  final Function()? onClear;
  final TextStyle? itemStyle;
  final InputLabel? inputLabel;
  final EdgeInsets? listPadding;
  final double? verticalSpacing;
  final EdgeInsets? childPadding;
  final BorderRadius? borderRadius;
  final Function(T value)? onChanged;
  final TextStyle? itemSelectedStyle;
  final BoxDecoration? boxDecoration;
  final DropdownHeightType heightType;
  final BoxConstraints? boxConstraints;
  final List<CustomDropdownItem<T>> items;
  final AutovalidateMode autovalidateMode;
  final String? Function(String? input)? validator;
  final List<String? Function(String? input)>? validators;
  final PagedListController<dynamic, CustomDropdownItem<T>>? listController;

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>>
    with SingleTickerProviderStateMixin {
  late final PagedListController<dynamic, CustomDropdownItem<T>>
  _listController;
  late final AnimationController _animationController;
  late final Animation<double> _opacityAnimation;
  late final Animation<double> _rotateAnimation;
  final _scrollController = ScrollController();
  final _dropdownHintChildKey = GlobalKey();
  // final _dropdownBuilderKey = GlobalKey();
  final _searchFocusNode = FocusNode();
  bool _canForceValidator = false;
  String _textSearchFilter = '';
  OverlayEntry? _overlayEntry;
  ModalRoute<dynamic>? _route;
  String _valueSelected = '';
  final _key = GlobalKey();
  bool _showClear = false;
  late Offset _offset;
  late Size _size;

  /// Controla se o pop da rota deve ser bloqueado.
  /// Quando o overlay está aberto, o primeiro pop fecha o dropdown
  /// (e o teclado); o segundo pop navega de volta.
  bool get _shouldBlockPop => _overlayEntry != null;

  bool get _isEnabled => !widget.isLoading && widget.isEnabled;

  /// Lista estática ([CustomDropdown.items]): sem `listController` externo,
  /// os itens são entregues direto ao controller, sem request nem loading.
  bool get _isStatic => widget.listController == null;

  List<CustomDropdownItem<T>> get _filteredItems => widget.items
      .where(
        (e) => e.label.toLowerCase().contains(_textSearchFilter.toLowerCase()),
      )
      .toList();

  /// Reflete [CustomDropdown.items] (com o filtro de busca) no controller.
  void _syncStaticItems() {
    if (!_isStatic || _listController.wasDisposed) return;
    _listController.update(_filteredItems, force: true);
  }

  bool _itemsChanged(List<CustomDropdownItem<T>> oldItems) {
    if (identical(oldItems, widget.items)) return false;
    if (oldItems.length != widget.items.length) return true;
    for (var i = 0; i < oldItems.length; i++) {
      if (oldItems[i].value != widget.items[i].value ||
          oldItems[i].label != widget.items[i].label) {
        return true;
      }
    }
    return false;
  }

  double get _fontSize {
    switch (widget.heightType) {
      case .medium:
        return AppFontSize.bodyMedium.value;
      case .normal:
        return (AppFontSize.bodyMedium.value + AppFontSize.bodySmall.value) / 2;
      case .small:
        return AppFontSize.bodySmall.value;
    }
  }

  BorderRadius get _borderRadius {
    switch (widget.heightType) {
      case .medium:
        return widget.borderRadius ?? context.theme.borderRadiusLG;
      case .normal:
        return widget.borderRadius ?? context.theme.borderRadiusLG;
      case .small:
        return widget.borderRadius ?? context.theme.borderRadiusLG;
    }
  }

  @override
  void initState() {
    super.initState();
    _valueSelected = widget.value;
    _showClear = widget.value.isNotEmpty && widget.onClear != null;
    _animationController = AnimationController(duration: .zero, vsync: this);
    _opacityAnimation = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(_animationController);
    _rotateAnimation = Tween<double>(
      begin: 1,
      end: .5,
    ).animate(_animationController);

    _listController =
        widget.listController ??
        PagedListController(
          preventNewFetch: true,
          initWithRequest: false,
          pageSize: widget.items.length,
        );

    if (_isStatic) {
      _listController.setListener(({
        required int pageKey,
        int? pageSize,
      }) async {
        return _filteredItems;
      });
      _syncStaticItems();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newRoute = ModalRoute.of(context);
    if (newRoute != _route) {
      _route?.animation?.removeStatusListener(_onRouteAnimationStatus);
      _route = newRoute;
      _route?.animation?.addStatusListener(_onRouteAnimationStatus);
    }
  }

  void _onRouteAnimationStatus(AnimationStatus status) {
    // Quando a rota começa a sair (pop), fecha o overlay imediatamente
    // para evitar que ele fique órfão e cause exceções.
    if (status == .reverse && _overlayEntry != null) {
      _closeDropdown();
    }
  }

  @override
  void didUpdateWidget(covariant CustomDropdown<T> oldWidget) {
    // Valor controlado pelo pai (ex.: limpo ao mudar outro filtro): sem isto
    // o campo seguia exibindo a seleção anterior até ser recriado.
    if (widget.value != oldWidget.value) _valueSelected = widget.value;
    _textSearchFilter = '';
    // Itens estáticos trocados pelo pai: recarrega a lista automaticamente.
    if (_itemsChanged(oldWidget.items)) _syncStaticItems();
    _showClear =
        (_valueSelected.isNotEmpty || _textSearchFilter.isNotEmpty) &&
        widget.onClear != null;
    if (widget.autovalidateMode != .disabled) {
      _canForceValidator = _valueSelected.isEmpty;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _route?.animation?.removeStatusListener(_onRouteAnimationStatus);
    if (widget.listController == null) _listController.dispose();
    _animationController.dispose();
    _scrollController.dispose();
    _searchFocusNode.dispose();
    _closeDropdown();
    super.dispose();
  }

  void _onChangedItem(BuildContext context, CustomDropdownItem<T> item) {
    setState(() {
      _textSearchFilter = '';
      _valueSelected = item.label;
      widget.onChanged?.call(item.value);
      _closeDropdown();
    });
  }

  void _showDropdown() {
    if (_overlayEntry != null) return;

    _animationController.forward();

    final overlay = Overlay.of(context, rootOverlay: true);

    _overlayEntry = OverlayEntry(
      builder: (context) => Material(
        color: Colors.transparent,
        child: _dropdownChild(overlay.context),
      ),
    );

    overlay.insert(_overlayEntry!);
  }

  void _closeDropdown() {
    try {
      if (mounted) FocusScope.of(context).requestScopeFocus();

      _overlayEntry?.remove();
      _overlayEntry?.dispose();
      _overlayEntry = null;

      // Limpa o filtro de busca e notifica o controller
      _listController.clearSearch();
      if (_isStatic && _textSearchFilter.isNotEmpty) {
        _textSearchFilter = '';
        _syncStaticItems();
      } else if (!_isStatic &&
          _listController.config.initWithRequest &&
          !_listController.wasDisposed) {
        // A próxima abertura busca de novo: já abre em loading.
        _listController.prepareNewRequest();
      }

      _animationController.isCompleted ? _animationController.reverse() : null;
    } catch (e) {
      // Caso o dropdown seja fechado rapidamente após aberto, pode ocorrer
      // uma exceção ao tentar remover o overlay. Nesse caso, apenas ignoramos.
    }
  }

  void _getWidgetInfos(BuildContext overlayContext) {
    try {
      final renderBox = _key.currentContext?.findRenderObject() as RenderBox;
      final overlayRenderBox = overlayContext.findRenderObject() as RenderBox?;
      _size = renderBox.size;
      _offset = renderBox.localToGlobal(.zero, ancestor: overlayRenderBox);
    } catch (e) {
      // Caso o dropdown seja fechado rapidamente após aberto, pode ocorrer
      // uma exceção ao tentar pegar o renderBox. Nesse caso, apenas ignoramos.
    }
  }

  bool _isOnTop(BoxConstraints constraints) {
    return (_offset.dy + (_size.height / 2)) <= constraints.maxHeight / 2;
  }

  double _getTopPosition(BoxConstraints constraints) {
    final view = View.of(context);
    final spacing = widget.verticalSpacing ?? Spacing.sm.value;
    final safeTop = view.viewPadding.top / view.devicePixelRatio;

    return _isOnTop(constraints) ? _offset.dy : safeTop + spacing;
  }

  double _getBottomPosition(BuildContext context, BoxConstraints constraints) {
    final keyboardHeight = Spacing.keyboardHeigth(context);
    final spacing = widget.verticalSpacing ?? Spacing.sm.value;
    final safeAreaBottom = context.mediaQuery.padding.bottom;

    if (_isOnTop(constraints)) {
      /// Dropdown abre para baixo: bottom = espaço entre o fundo da
      /// área útil e o fundo do dropdown (limitado pelo spacing).
      return safeAreaBottom + spacing + keyboardHeight;
    }

    /// Fundo do widget na tela.
    final widgetBottom = _offset.dy + _size.height;

    /// Dropdown abre para cima: bottom = distância do fundo do widget
    /// até o fundo da tela, garantindo que não fique atrás do teclado.
    final distanceToBottom = constraints.maxHeight - widgetBottom;
    if (keyboardHeight + spacing > distanceToBottom) {
      /// O teclado cobre o espaço abaixo do widget — ajusta o bottom
      /// para que o dropdown fique acima do teclado.
      return keyboardHeight + spacing;
    }
    return distanceToBottom > 0 ? distanceToBottom : spacing;
  }

  double get _getLeftPosition => _offset.dx;

  double _getRightPosition(BoxConstraints constraints) =>
      constraints.maxWidth - _offset.dx - _size.width;

  String? _validator(String? input) {
    String? error = widget.validator?.call(input);
    widget.validators?.forEach((val) {
      if (error == null) {
        error = val(input);
        return;
      }
    });
    return error;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_shouldBlockPop,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _shouldBlockPop) {
          _closeDropdown();
        }
      },
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (BuildContext context, Widget? child) {
          return Column(
            mainAxisSize: .min,
            spacing: Spacing.xxxs.value,
            crossAxisAlignment: widget.isExpanded ? .stretch : .start,
            children: [
              if (widget.inputLabel != null) widget.inputLabel!,
              Flexible(
                child: AnimatedOpacity(
                  opacity: _opacityAnimation.value,
                  duration: .zero,
                  child: child,
                ),
              ),
            ],
          );
        },
        child: FormField<String>(
          enabled: _isEnabled,
          validator: _validator,
          initialValue: _valueSelected,
          key: ValueKey(_valueSelected),
          autovalidateMode: widget.autovalidateMode,
          forceErrorText: _canForceValidator
              ? _validator(_valueSelected)
              : null,
          builder: (c) {
            return Column(
              mainAxisSize: .min,
              crossAxisAlignment: widget.isExpanded ? .stretch : .start,
              children: [
                Semantics(
                  key: _key,
                  button: true,
                  child: _container(
                    child: _hintChild(key: ValueKey(_valueSelected)),
                    hasError: c.hasError,
                  ),
                ),
                if (c.hasError) ...[
                  Padding(
                    padding: .only(
                      top: Spacing.xxs.value,
                      left: widget.childPadding?.left ?? Spacing.xs.value,
                      right: widget.childPadding?.right ?? Spacing.xs.value,
                    ),
                    child: Text(
                      c.errorText ?? '',
                      style: c.context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _container({required Widget child, bool hasError = false}) {
    return DecoratedBox(
      decoration:
          widget.boxDecoration ??
          BoxDecoration(
            color: widget.isEnabled ? context.colorScheme.surface : null,
            borderRadius: _borderRadius,
            border: .all(
              color: hasError
                  ? context.colorScheme.error
                  : context.isDarkMode
                  ? context.colorScheme.outline
                  : AppThemeBase.inputBorder,
              width: context.isDarkMode ? 1 : (widget.isEnabled ? .5 : .25),
            ),
          ),
      child: ConstrainedBox(
        constraints: widget.boxConstraints ?? BoxConstraints(),
        child: IntrinsicWidth(
          stepWidth: widget.isExpanded
              ? widget.boxConstraints?.maxWidth ?? .infinity
              : (widget.boxConstraints?.minWidth ?? 0) < context.screenWidth
              ? widget.boxConstraints?.minWidth
              : null,
          child: ClipRRect(
            borderRadius: widget.boxDecoration?.borderRadius ?? _borderRadius,
            child: child,
          ),
        ),
      ),
    );
  }

  Widget _dropdownChild(BuildContext overlayContext) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _getWidgetInfos(overlayContext);
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  if (Spacing.keyboardIsOpened(context)) {
                    FocusScope.of(context).requestScopeFocus();
                  } else {
                    _closeDropdown();
                  }
                },
                child: Container(color: Colors.transparent),
              ),
            ),
            Positioned(
              left: _getLeftPosition,
              top: _getTopPosition(constraints),
              right: _getRightPosition(constraints),
              bottom: _getBottomPosition(overlayContext, constraints),
              child: GestureDetector(
                onTap: () {}, // Previne que o tap no dropdown o feche
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .stretch,
                  mainAxisAlignment: _isOnTop(constraints) ? .start : .end,
                  children: [
                    Flexible(
                      child: _container(child: _dropdownBuilder(constraints)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _dropdownBuilder(BoxConstraints constraints) {
    return _DropdownBuilder(
      width: _size.width,
      items: widget.items,
      fontSize: _fontSize,
      padding: widget.listPadding,
      itemStyle: widget.itemStyle,
      key: ValueKey(_valueSelected),
      valueSelected: _valueSelected,
      heightType: widget.heightType,
      isOnTop: _isOnTop(constraints),
      listController: _listController,
      listPadding: widget.listPadding,
      placeholder: widget.placeholder,
      scrollController: _scrollController,
      itemSelectedStyle: widget.itemSelectedStyle,
      hintChild: _hintChild(
        key: _dropdownHintChildKey,
        focusNode: _searchFocusNode,
      ),
      boxDecoration:
          widget.boxDecoration ??
          BoxDecoration(
            borderRadius: _borderRadius,
            color: context.colorScheme.surface,
            border: .all(
              color: context.isDarkMode
                  ? context.colorScheme.outline
                  : AppThemeBase.inputBorder,
              width: context.isDarkMode ? 1 : .5,
            ),
          ),
      onChanged: (item) => _onChangedItem(context, item),
    );
  }

  Widget _hintChild({required Key? key, FocusNode? focusNode}) {
    return _DropdownHintChild(
      key: key,
      onClear: () {
        setState(() {
          _textSearchFilter = '';
          _valueSelected = '';
        });
        widget.onClear?.call();
      },
      onTap: () {
        if (_animationController.isDismissed && !widget.readOnly) {
          _showDropdown();
        }
      },
      onSearchChanged: (input) {
        _textSearchFilter = input ?? '';
        if (_isStatic) {
          _syncStaticItems();
        } else if (mounted && !_listController.wasDisposed) {
          _listController.search(_textSearchFilter);
        }
      },
      icon: widget.icon,
      fontSize: _fontSize,
      focusNode: focusNode,
      isEnabled: _isEnabled,
      showClear: _showClear,
      isLoading: widget.isLoading,
      prefixIcon: widget.prefixIcon,
      isExpanded: widget.isExpanded,
      heightType: widget.heightType,
      valueSelected: _valueSelected,
      placeholder: widget.placeholder,
      rotateAnimation: _rotateAnimation,
      boxDecoration: widget.boxDecoration,
      readOnly: widget.readOnly || !widget.canSearch,
      canSearch: widget.canSearch && _animationController.isCompleted,
    );
  }
}
