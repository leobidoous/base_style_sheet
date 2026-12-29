part of 'custom_dropdown.dart';

class _DropdownList<T> extends StatelessWidget {
  const _DropdownList({
    super.key,
    required this.items,
    required this.padding,
    required this.fontSize,
    required this.onChanged,
    required this.itemStyle,
    required this.heightType,
    required this.valueSelected,
    required this.listController,
    required this.scrollController,
    required this.itemSelectedStyle,
  });

  final double fontSize;
  final EdgeInsets? padding;
  final String valueSelected;
  final TextStyle? itemStyle;
  final TextStyle? itemSelectedStyle;
  final DropdownHeightType heightType;
  final ScrollController scrollController;
  final List<CustomDropdownItem<T>> items;
  final Function(CustomDropdownItem<T>) onChanged;
  final PagedListController<dynamic, CustomDropdownItem<T>> listController;

  @override
  Widget build(BuildContext context) {
    return PagedListView(
      shrinkWrap: true,
      safeAreaLastItem: false,
      listController: listController,
      scrollController: scrollController,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      allowRefresh: !listController.config.preventNewFetch,
      separatorBuilder: (_, index) => const CustomDivider(height: 0),
      noItemsFoundIndicatorBuilder: (_, onRefresh) {
        return ListEmpty(
          header: Icon(
            Icons.search_rounded,
            size: ScreenSizeType.phone.width * .15,
          ),
          message: 'Nenhum item encontrado',
          padding: padding ?? .all(Spacing.sm.value),
        );
      },
      newPageProgressIndicatorBuilder: (_) =>
          _SearchingIndicator(padding: padding),
      firstPageProgressIndicatorBuilder: (_) {
        if (context.isDarkMode) {
          return _SearchingIndicator(padding: padding);
        }
        return ListView.separated(
          itemCount: 5,
          shrinkWrap: true,
          padding: .zero,
          separatorBuilder: (_, index) => const CustomDivider(height: 0),
          itemBuilder: (_, index) {
            return CustomCard(
              shaddow: [],
              color: Colors.transparent,
              border: context.theme.borderNone,
              borderRadius: context.theme.borderRadiusNone,
              constraints: BoxConstraints(
                minHeight: switch (heightType) {
                  .medium => AppThemeBase.buttonHeightMD,
                  .normal => AppThemeBase.buttonHeightNM,
                  .small => AppThemeBase.buttonHeightSM,
                },
              ),
              padding: padding ?? .symmetric(horizontal: fontSize),
              child: Align(
                alignment: .centerLeft,
                child: CustomShimmer(height: fontSize),
              ),
            );
          },
        );
      },
      newPageErrorIndicatorBuilder: (_, error, onRefresh) {
        return CustomRequestError(
          isSafeArea: false,
          onPressed: onRefresh,
          message: error?.toString(),
          btnLabel: 'Buscar novamente',
          padding: padding ?? .all(Spacing.sm.value),
        );
      },
      firstPageErrorIndicatorBuilder: (_, error, onRefresh) {
        return CustomRequestError(
          isSafeArea: false,
          onPressed: onRefresh,
          btnLabel: 'Buscar novamente',
          message: error?.toString(),
          padding: padding ?? .all(Spacing.sm.value),
        );
      },
      itemBuilder: (context, item, index) {
        return CustomCard(
          shaddow: [],
          color: Colors.transparent,
          border: context.theme.borderNone,
          onTap: () => onChanged(item),
          borderRadius: context.theme.borderRadiusNone,
          constraints: BoxConstraints(
            minHeight: switch (heightType) {
              .medium => AppThemeBase.buttonHeightMD,
              .normal => AppThemeBase.buttonHeightNM,
              .small => AppThemeBase.buttonHeightSM,
            },
          ),
          padding: padding ?? .symmetric(horizontal: fontSize),
          child: Align(
            alignment: .centerLeft,
            child:
                item.item ??
                CustomScrollContent(
                  scrollDirection: .horizontal,
                  child: Text(
                    item.label,
                    style: item.label == valueSelected
                        ? itemSelectedStyle ??
                              context.textTheme.bodyMedium?.copyWith(
                                fontSize: fontSize,
                                color: context.actionForeground,
                                fontWeight: AppFontWeight.bold.value,
                              )
                        : itemStyle ?? context.textTheme.bodyMedium,
                  ),
                ),
          ),
        );
      },
    );
  }
}

class _SearchingIndicator extends StatelessWidget {
  const _SearchingIndicator({required this.padding});

  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          padding ??
          .symmetric(horizontal: Spacing.sm.value, vertical: Spacing.xs.value),
      child: Column(
        children: [
          CustomLoading(
            height: AppFontSize.iconButton.value,
            width: AppFontSize.iconButton.value,
          ),
          Text('Buscando...', style: context.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
