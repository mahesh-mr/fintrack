import 'package:fintrack/controller/controller/common_provider.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/ui_utils.dart';

class CustomDropdownWidget extends StatefulWidget {
  const CustomDropdownWidget({
    super.key,
    this.borderColor,
    this.value,
    this.values,
    this.items,
    this.onChanged,
    this.onMultipleChanged,
    this.width,
    this.containerColor,
    this.height,
    this.radius,
    this.arrowWidth,
    this.defaultColor,
    this.arrowColor,
    this.hintText,
    this.errorText,
    this.hasError = false,
    this.onClear,
    this.showClearIcon = true,
    this.textAlign,
    this.showSearch = false,
    this.searchHintText,
    this.noItemsFoundText,
    this.maxDropdownHeight,
    this.forceOpenUpwards = false,
    this.iconVertcialMargin,
    this.isMultipleSelection = false,
    this.multipleSelectionHintText,
    this.doneButtonText,
    this.validateMultipleSelection = false, // New validation parameter
    this.multipleSelectionErrorText, // Custom error message
    this.aboveHeight,
    this.title,
    this.selectedPrefix,
    this.textColor,
    this.isOpenBorderColor,
    this.isSelectedCrdColor,
    this.compact = false,
    this.textStyleType,
    this.labelPadding,
    this.arrowEndPadding,
    this.arrowIconSize,
    this.fitHint = false,
  });

  final String? value;
  final Color? textColor;
  final List<String>? values;
  final Color? containerColor;
  final Color? borderColor;
  final List<DropdownMenuItem<String>>? items;
  final void Function(String?)? onChanged;
  final void Function(List<String>)? onMultipleChanged;
  final double? width;
  final double? height;
  final double? radius;
  final double? arrowWidth;
  final Color? defaultColor;
  final Color? arrowColor;
  final String? hintText;
  final String? errorText;
  final bool hasError;
  final VoidCallback? onClear;
  final bool showClearIcon;
  final TextAlign? textAlign;
  final bool showSearch;
  final String? searchHintText;
  final String? noItemsFoundText;
  final double? maxDropdownHeight;
  final bool forceOpenUpwards;
  final bool isMultipleSelection;
  final double? iconVertcialMargin;
  final String? doneButtonText;
  final String? multipleSelectionHintText;
  final bool validateMultipleSelection;
  final String? multipleSelectionErrorText;
  final double? aboveHeight;
  final String? title;
  final String? selectedPrefix;
  final Color? isOpenBorderColor;
  final Color? isSelectedCrdColor;
  final bool compact;
  final TextStyleType? textStyleType;
  final EdgeInsetsGeometry? labelPadding;
  final double? arrowEndPadding;
  final double? arrowIconSize;
  final bool fitHint;

  @override
  State<CustomDropdownWidget> createState() => _CustomDropdownWidgetState();
}

class _CustomDropdownWidgetState extends State<CustomDropdownWidget>
    with SingleTickerProviderStateMixin {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _dropdownKey = GlobalKey();
  late AnimationController _animationController;
  late Animation<double> _animation;
  late CommonProvider _dropdownProvider;

  // Search functionality
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _dropdownProvider = CommonProvider();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _dropdownProvider.setFilteredItems(widget.items ?? []);

    // Initialize selected values for multiple selection
    if (widget.isMultipleSelection && widget.values != null) {
      _dropdownProvider.initMultipleSelection(widget.values!);
    }
  }

  @override
  void didUpdateWidget(CustomDropdownWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!widget.isMultipleSelection) return;

    final nextValues = widget.values ?? const <String>[];
    final prevValues = oldWidget.values ?? const <String>[];
    if (!_listEquals(nextValues, prevValues)) {
      _dropdownProvider.syncMultipleSelectionFromWidget(nextValues);
    }
  }
  // @override
  // void didUpdateWidget(CustomDropdownWidget oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   // Update selected values when widget updates
  //   if (widget.isMultipleSelection && widget.values != null) {
  //     _selectedValues = List.from(widget.values!);
  //     _tempSelectedValues = List.from(widget.values!);
  //     _hasUnconfirmedSelection = false;
  //   }
  // }

  @override
  void dispose() {
    _removeOverlay();
    _animationController.dispose();
    _dropdownProvider.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    if (_dropdownProvider.isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    if (widget.items == null || widget.items!.isEmpty) return;

    _dropdownProvider.setFilteredItems(widget.items!);
    _searchController.clear();

    // Reset temporary selection to current confirmed selection
    if (widget.isMultipleSelection) {
      _dropdownProvider.resetTempSelection(_dropdownProvider.selectedValues);
    }
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    _animationController.forward();
    _dropdownProvider.setOpen(true);

    // Focus search field if search is enabled
    // if (widget.showSearch) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     _searchFocusNode.requestFocus();
    //   });
    // }
  }

  void _closeDropdown() {
    // Check for unconfirmed selections when closing
    if (widget.isMultipleSelection &&
        widget.validateMultipleSelection &&
        _dropdownProvider.hasUnconfirmedSelection) {
      // Show validation error - selections made but not confirmed
      _showValidationError();
      return;
    }

    _animationController.reverse().then((_) {
      _removeOverlay();
      if (mounted) {
        _dropdownProvider.setOpen(false);
      }
    });
  }

  void _showValidationError() {
    UiUtils.showSnackBarMessage(
      context,
      widget.multipleSelectionErrorText ??
          "Please click 'Confirm Selection' to apply your changes",
      isSuccess: false,
    );
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _clearSelection() {
    if (widget.isMultipleSelection) {
      _dropdownProvider.clearMultipleSelection();
      widget.onMultipleChanged?.call([]);
    } else {
      widget.onChanged?.call(null);
    }
    widget.onClear?.call();
    if (_dropdownProvider.isOpen) {
      _closeDropdown();
    }
  }

  void _filterItems(String query) {
    _dropdownProvider.setSearchText(query);

    final items = widget.items ?? [];

    if (query.isEmpty) {
      _dropdownProvider.setFilteredItems(items);
    } else {
      final filtered = items.where((item) {
        final text = _getTextFromWidget(item.child);
        return text.toLowerCase().contains(query.toLowerCase());
      }).toList();

      _dropdownProvider.setFilteredItems(filtered);
    }
  }
  // void _filterItems(String query) {
  //   // Update search text in provider
  //   _dropdownProvider.setSearchText(query);

  //   // Use provider instead of setState
  //   if (query.isEmpty) {
  //     _dropdownProvider.setFilteredItems(widget.items ?? []);
  //   } else {
  //     final filtered = widget.items!.where((item) {
  //       // Extract text from the child widget for filtering
  //       final text = _getTextFromWidget(item.child);
  //       return text.toLowerCase().contains(query.toLowerCase());
  //     }).toList();
  //     _dropdownProvider.setFilteredItems(filtered);
  //   }
  // }

  String _getTextFromWidget(Widget widget) {
    if (widget is Text) {
      return widget.data ?? '';
    } else if (widget is RichText) {
      return widget.text.toPlainText();
    }
    // Add more widget types as needed
    return '';
  }

  bool get _hasValue {
    if (widget.isMultipleSelection) {
      return _dropdownProvider.selectedValues.isNotEmpty;
    }
    final value = widget.value;
    if (value == null || value.isEmpty || value == "0") {
      return false;
    }
    final items = widget.items;
    if (items == null || items.isEmpty) {
      return false;
    }
    return items.any((item) => item.value == value);
  }

  bool get _hasValidationError {
    return widget.isMultipleSelection &&
        widget.validateMultipleSelection &&
        _dropdownProvider.hasUnconfirmedSelection;
  }

  bool get _shouldShowValidationError {
    return _hasValidationError && !_dropdownProvider.isOpen;
  }

  void _toggleTempSelection(String value) {
    _dropdownProvider.toggleTempSelection(value, _listEquals);
  }

  bool _listEquals(List<String> list1, List<String> list2) {
    if (list1.length != list2.length) return false;
    final sortedList1 = List<String>.from(list1)..sort();
    final sortedList2 = List<String>.from(list2)..sort();
    for (int i = 0; i < sortedList1.length; i++) {
      if (sortedList1[i] != sortedList2[i]) return false;
    }
    return true;
  }

  void _confirmMultipleSelection() {
    _dropdownProvider.confirmMultipleSelection();
    widget.onMultipleChanged?.call(List.from(_dropdownProvider.selectedValues));
    _closeDropdown();
  }

  Widget _buildDoneButton() {
    if (!widget.isMultipleSelection ||
        _dropdownProvider.tempSelectedValues.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: widget.borderColor ?? context.textColor,
            width: 1.0,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _confirmMultipleSelection,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16.rw(context),
              vertical: 12.rh(context),
            ),
            decoration: BoxDecoration(
              color: _dropdownProvider.hasUnconfirmedSelection
                  ? context.mainColor.withValues(alpha: 0.1)
                  : null,
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_dropdownProvider.hasUnconfirmedSelection) ...[
                    Icon(
                      Icons.warning_amber_rounded,
                      color: context.mainColor,
                      size: 18.rf(context),
                    ),
                    SizedBox(width: 8.rw(context)),
                  ],
                  Text(
                    widget.doneButtonText ??
                        "Done (${_dropdownProvider.tempSelectedValues.length} selected)",
                    style: TextStyle(
                      color: context.mainColor,
                      fontSize: 14.rf(context),
                      fontWeight: _dropdownProvider.hasUnconfirmedSelection
                          ? FontWeight.w700
                          : FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 40.rh(context),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: widget.borderColor ?? context.textColor,
            width: 1.rw(context),
          ),
        ),
      ),
      child: Consumer<CommonProvider>(
        builder: (context, provider, child) {
          return TextField(
            cursorColor: context.mainColor,
            controller: _searchController,
            focusNode: _searchFocusNode,
            onChanged: _filterItems,
            decoration: InputDecoration(
              hintText: widget.searchHintText ?? "Search...",
              prefixIcon: Icon(
                Icons.search,
                color: context.textColor.withValues(alpha: 0.6),
                size: 20.rf(context),
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        _filterItems('');
                      },
                      child: Icon(
                        Icons.close,
                        color: context.textColor.withValues(alpha: 0.6),
                        size: 18.rf(context),
                      ),
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 0.rw(context),
                vertical: 0.rh(context),
              ),
            ),
            style: TextStyle(
              color: context.textColor,
              fontSize: 14.rf(context),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNoItemsFound() {
    return Container(
      padding: EdgeInsets.all(16.rw(context)),
      child: Center(
        child: Text(
          widget.noItemsFoundText ?? "No items found",
          style: TextStyle(
            color: context.textColor.withValues(alpha: 0.6),
            fontSize: 14.rf(context),
          ),
        ),
      ),
    );
  }

  String _getDisplayText(String title) {
    if (widget.isMultipleSelection) {
      if (_dropdownProvider.selectedValues.isEmpty) {
        return widget.multipleSelectionHintText ??
            widget.hintText ??
            "Select options";
      } else if (_dropdownProvider.selectedValues.length == 1) {
        final selectedItem = widget.items?.firstWhere(
          (item) => item.value == _dropdownProvider.selectedValues.first,
          orElse: () => const DropdownMenuItem(value: '', child: Text('')),
        );
        return _getTextFromWidget(selectedItem?.child ?? const Text(''));
      } else {
        return "${_dropdownProvider.selectedValues.length} $title selected";
      }
    } else {
      return widget.hintText ?? "Select an option";
    }
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => ChangeNotifierProvider.value(
        value: _dropdownProvider,
        child: Consumer<CommonProvider>(
          builder: (context, provider, child) {
            final mediaQuery = MediaQuery.of(context);
            final keyboardHeight = mediaQuery.viewInsets.bottom;
            final screenHeight = mediaQuery.size.height;
            final isKeyboardOpen = keyboardHeight > 0;

            RenderBox? renderBox =
                _dropdownKey.currentContext?.findRenderObject() as RenderBox?;
            final size = renderBox?.size ?? Size.zero;
            final overlayW = widget.compact
                ? (size.width < 130.rw(context) ? 130.rw(context) : size.width)
                : size.width;
            final position =
                renderBox?.localToGlobal(Offset.zero) ?? Offset.zero;

            final topPadding = mediaQuery.padding.top + 10;
            final visibleScreenBottom = screenHeight - keyboardHeight - 10;

            final spaceBelow =
                visibleScreenBottom - (position.dy + size.height);
            final spaceAbove = position.dy - topPadding;

            final maxDropdownHeight =
                widget.maxDropdownHeight ??
                (widget.isMultipleSelection
                    ? 320.rh(context)
                    : 270.rh(context));

            final searchFieldHeight = widget.showSearch ? 40.rh(context) : 0.0;
            final doneButtonHeight =
                (widget.isMultipleSelection &&
                    _dropdownProvider.tempSelectedValues.isNotEmpty)
                ? 48.rh(context)
                : 0.0;
            final itemCount = provider.filteredItems.length;
            final double listHeight = itemCount == 0
                ? 50.rh(context)
                : (itemCount * 48.rh(context));

            double totalContentHeight =
                searchFieldHeight +
                listHeight +
                doneButtonHeight +
                8.rh(context);
            if (totalContentHeight > maxDropdownHeight) {
              totalContentHeight = maxDropdownHeight;
            }

            bool openUpwards = widget.forceOpenUpwards;
            if (!openUpwards) {
              if (isKeyboardOpen || spaceBelow < totalContentHeight) {
                if (spaceAbove > spaceBelow ||
                    spaceBelow < totalContentHeight) {
                  openUpwards = true;
                }
              }
            }

            double availableSpace = openUpwards ? spaceAbove : spaceBelow;
            double effectiveMaxHeight = totalContentHeight;

            if (availableSpace > 100 && totalContentHeight > availableSpace) {
              effectiveMaxHeight = availableSpace;
            } else if (availableSpace <= 100 &&
                openUpwards &&
                spaceBelow > spaceAbove) {
              openUpwards = false;
              effectiveMaxHeight = spaceBelow > 100
                  ? spaceBelow
                  : maxDropdownHeight;
            }

            double offsetY = openUpwards
                ? (-effectiveMaxHeight - 6)
                : (size.height + 6);

            return Stack(
              children: [
                /// 👇 THIS allows background scroll + outside tap close
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      _closeDropdown();
                    },
                    child: const SizedBox(),
                  ),
                ),

                Positioned(
                  width: overlayW,
                  child: CompositedTransformFollower(
                    link: _layerLink,
                    showWhenUnlinked: false,
                    offset: Offset(
                      widget.compact ? size.width - overlayW : 0,
                      offsetY,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        // Prevent closing when tapping inside the dropdown
                      },
                      child: Material(
                        color: Colors.transparent,
                        elevation: 0,
                        borderRadius: BorderRadius.circular(
                          widget.radius ?? 10.rf(context),
                        ),
                        child: AnimatedBuilder(
                          animation: _animation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: 0.95 + (_animation.value * 0.05),
                              alignment: openUpwards
                                  ? Alignment.bottomCenter
                                  : Alignment.topCenter,
                              child: Opacity(
                                opacity: _animation.value,
                                child: StatefulBuilder(
                                  builder: (context, setOverlayState) {
                                    return Container(
                                      constraints: BoxConstraints(
                                        maxHeight: effectiveMaxHeight,
                                        minWidth: overlayW,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            widget.containerColor ??
                                            context.cardColor,
                                        borderRadius: BorderRadius.circular(
                                          widget.radius ?? 10.rf(context),
                                        ),
                                        border: Border.all(
                                          color: widget.hasError
                                              ? context.failureColor
                                              : (widget.borderColor ??
                                                    context.textColor),
                                          width: 1.5.rw(context),
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.1,
                                            ),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(
                                          widget.radius ?? 10.rf(context),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            // Search field (only if showSearch is true)
                                            if (widget.showSearch)
                                              _buildSearchField(),
                                            // Items list
                                            Flexible(
                                              child: Consumer<CommonProvider>(
                                                builder: (context, provider, child) {
                                                  return provider
                                                          .filteredItems
                                                          .isEmpty
                                                      ? _buildNoItemsFound()
                                                      : ListView.builder(
                                                          padding:
                                                              EdgeInsets.zero,
                                                          shrinkWrap: true,
                                                          itemCount: provider
                                                              .filteredItems
                                                              .length,
                                                          itemBuilder: (context, index) {
                                                            final item = provider
                                                                .filteredItems[index];
                                                            final itemValue =
                                                                item.value
                                                                    ?.toString() ??
                                                                '';
                                                            final isSelected =
                                                                widget
                                                                    .isMultipleSelection
                                                                ? _dropdownProvider
                                                                      .tempSelectedValues
                                                                      .contains(
                                                                        itemValue,
                                                                      )
                                                                : itemValue ==
                                                                      widget
                                                                          .value;
                                                            return InkWell(
                                                              onTap: () {
                                                                if (widget
                                                                    .isMultipleSelection) {
                                                                  setOverlayState(() {
                                                                    _toggleTempSelection(
                                                                      itemValue,
                                                                    );
                                                                  });
                                                                  // Provider notifyListeners already called via toggleTempSelection
                                                                } else {
                                                                  widget
                                                                      .onChanged
                                                                      ?.call(
                                                                        item.value,
                                                                      );
                                                                  _closeDropdown();
                                                                }
                                                              },
                                                              child: Container(
                                                                width: double
                                                                    .infinity,
                                                                padding: EdgeInsets.symmetric(
                                                                  horizontal: 16
                                                                      .rw(
                                                                        context,
                                                                      ),
                                                                  vertical: 12
                                                                      .rh(
                                                                        context,
                                                                      ),
                                                                ),
                                                                decoration: BoxDecoration(
                                                                  color:
                                                                      isSelected
                                                                      ? widget.isSelectedCrdColor ??
                                                                            context.cardColor
                                                                      : null,
                                                                  border:
                                                                      index <
                                                                          provider.filteredItems.length -
                                                                              1
                                                                      ? Border(
                                                                          bottom: BorderSide(
                                                                            color:
                                                                                widget.isOpenBorderColor ??
                                                                                context.textColor,
                                                                          ),
                                                                        )
                                                                      : null,
                                                                ),
                                                                child: Row(
                                                                  children: [
                                                                    if (widget
                                                                        .isMultipleSelection) ...[
                                                                      Icon(
                                                                        isSelected
                                                                            ? Icons.check_box
                                                                            : Icons.check_box_outline_blank,
                                                                        color:
                                                                            isSelected
                                                                            ? context.mainColor
                                                                            : context.textColor.withValues(
                                                                                alpha: 0.6,
                                                                              ),
                                                                        size: 20.rf(
                                                                          context,
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        width: 12.rw(
                                                                          context,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                    Expanded(
                                                                      child: item
                                                                          .child,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        );
                                                },
                                              ),
                                            ), // Done button for multiple selection
                                            _buildDoneButton(),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  //!doprdown main section

  Widget _fit(Widget child) =>
      widget.compact ? IntrinsicWidth(child: child) : child;

  Widget _closedLabel({
    required String title,
    required Color color,
    required TextStyleType styleType,
  }) {
    final text = UiUtils.textWidgetCard(
      styleType: styleType,
      color: color,
      textAlign: widget.textAlign,
      title: title,
      context: context,
      maxLines: widget.fitHint ? null : 1,
      overflow: widget.fitHint ? TextOverflow.visible : TextOverflow.ellipsis,
    );
    if (!widget.fitHint) return text;
    final alignment = switch (widget.textAlign) {
      TextAlign.center => Alignment.center,
      TextAlign.end || TextAlign.right => Alignment.centerRight,
      _ => Alignment.centerLeft,
    };
    return FittedBox(fit: BoxFit.scaleDown, alignment: alignment, child: text);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _dropdownProvider,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CompositedTransformTarget(
            link: _layerLink,
            child: GestureDetector(
              key: _dropdownKey,
              onTap: _toggleDropdown,
              child: Consumer<CommonProvider>(
                builder: (context, provider, child) {
                  return Container(
                    height: widget.height ?? 50.rh(context),
                    width: widget.width ?? double.infinity,
                    decoration: widget.compact
                        ? null
                        : BoxDecoration(
                            color: widget.containerColor ?? context.cardColor,
                            borderRadius: BorderRadius.circular(
                              widget.radius ?? 10.rf(context),
                            ),
                            border: Border.all(
                              width: 1.5.rw(context),
                              color: widget.hasError
                                  ? context.failureColor
                                  : (provider.isOpen
                                        ? widget.isOpenBorderColor ??
                                              context.textColor
                                        : (widget.borderColor ??
                                              context.textColor)),
                            ),
                          ),
                    child: Row(
                      mainAxisSize: widget.compact
                          ? MainAxisSize.min
                          : MainAxisSize.max,

                      children: [
                        Flexible(
                          fit: widget.compact ? FlexFit.loose : FlexFit.tight,

                          child: _fit(
                            Padding(
                              padding:
                                  widget.labelPadding ??
                                  EdgeInsets.symmetric(
                                    horizontal: widget.compact
                                        ? 0
                                        : 12.rw(context),
                                  ),
                              child: widget.isMultipleSelection
                                  ? _closedLabel(
                                      styleType:
                                          widget.textStyleType ??
                                          TextStyleType.bodyText1,
                                      color: _hasValue
                                          ? widget.textColor ??
                                                context.textColor
                                          : widget.textColor ??
                                                context.textColor,
                                      title: _getDisplayText(widget.title!),
                                    )
                                  : widget.value == null || widget.items == null
                                  ? _closedLabel(
                                      styleType:
                                          widget.textStyleType ??
                                          TextStyleType.bodyText1,
                                      color:
                                          widget.textColor ?? context.textColor,
                                      title:
                                          widget.hintText ?? "Select an option",
                                    )
                                  : widget.items!.any(
                                      (item) => item.value == widget.value,
                                    )
                                  ? widget.selectedPrefix != null
                                        ? _closedLabel(
                                            styleType:
                                                widget.textStyleType ??
                                                TextStyleType.smallRegular,
                                            color:
                                                widget.textColor ??
                                                context.textColor,
                                            title:
                                                "${widget.selectedPrefix} : ${widget.value}",
                                          )
                                        : widget.items!
                                              .firstWhere(
                                                (item) =>
                                                    item.value == widget.value,
                                              )
                                              .child
                                  : _closedLabel(
                                      styleType:
                                          widget.textStyleType ??
                                          TextStyleType.bodyText1,
                                      color: context.textColor,
                                      title:
                                          widget.hintText ?? "Select an option",
                                    ),
                            ),
                          ),
                        ),
                        Container(
                          height: double.infinity,
                          width: widget.compact
                              ? null
                              : (widget.arrowWidth ?? 40.rw(context)),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(
                                widget.radius ?? 10.rf(context),
                              ),
                              bottomRight: Radius.circular(
                                widget.radius ?? 10.rf(context),
                              ),
                            ),
                          ),
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: widget.compact ? 4.rw(context) : 0,
                                right: widget.compact
                                    ? 0
                                    : (widget.arrowEndPadding ?? 8.rh(context)),
                              ),
                              child: _hasValue && widget.showClearIcon
                                  ? GestureDetector(
                                      onTap: () {
                                        _clearSelection();
                                      },
                                      child: Icon(
                                        Icons.close,
                                        color:
                                            widget.arrowColor ??
                                            context.textColor,
                                        size:
                                            widget.arrowIconSize ??
                                            18.rf(context),
                                      ),
                                    )
                                  :
                                    // if (widget.showSearch)
                                    //   Icon(
                                    //     Icons.search,
                                    //     color: widget.arrowColor ??
                                    //         context.textColor,
                                    //     size: 16.rf(context),
                                    //   ),
                                    // if (widget.showSearch)
                                    //   SizedBox(width: 2.rw(context)),
                                    AnimatedRotation(
                                      turns: provider.isOpen ? 0.5 : 0,
                                      duration: const Duration(
                                        milliseconds: 200,
                                      ),
                                      child: Icon(
                                        Icons.keyboard_arrow_down,
                                        color:
                                            widget.arrowColor ??
                                            context.textColor,
                                        size:
                                            widget.arrowIconSize ??
                                            20.rf(context),
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          if ((widget.hasError && widget.errorText != null) ||
              _shouldShowValidationError)
            Padding(
              padding: EdgeInsets.only(top: 6.rh(context), left: 4.rw(context)),
              child: Text(
                _shouldShowValidationError
                    ? (widget.multipleSelectionErrorText ??
                          "Please click 'Confirm Selection' to apply your changes")
                    : widget.errorText!,
                style: TextStyle(
                  color: context.failureColor,
                  fontSize: 12.rf(context),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}
