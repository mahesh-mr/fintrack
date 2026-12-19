import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class CustomTabBarWidget extends StatelessWidget {
  const CustomTabBarWidget({
    super.key,
    required this.height,
    required this.marginHorizontal,
    this.onTap,
    required this.controller,
    required this.unselectedLebelSize,
    required this.selectedLebelSize,
    required this.tabTexts,
    required this.selectedIndex,
    this.titleLeftPadding,
    this.isScrollable = true,
    this.horizontalMargin,
  });

  final double height;
  final double marginHorizontal;
  final void Function(int)? onTap;
  final TabController controller;
  final double unselectedLebelSize;
  final double selectedLebelSize;
  final List<String> tabTexts;
  final int selectedIndex;
  final double? titleLeftPadding;
  final bool isScrollable;
  final double? horizontalMargin;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: EdgeInsets.symmetric(
        vertical: 10.rh(context),
        horizontal: horizontalMargin ?? 0.rh(context),
      ),
      decoration: BoxDecoration(
        color: context.textColor.withValues(alpha: 0.2),
        borderRadius: BorderRadius.all(Radius.circular(10.rf(context))),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: TabBar(
          isScrollable: isScrollable,
          tabAlignment: isScrollable ? TabAlignment.start : TabAlignment.fill,
          labelPadding: EdgeInsets.symmetric(
            horizontal: titleLeftPadding ?? 10.rw(context),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          onTap: onTap,
          dragStartBehavior: DragStartBehavior.start,
          controller: controller,
          physics: const BouncingScrollPhysics(),
          dividerColor: Colors.transparent,
          labelStyle: TextStyle(
            fontSize: selectedLebelSize,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: unselectedLebelSize,
            fontWeight: FontWeight.w500,
          ),
          labelColor: context.buttonForegroundColor,
          unselectedLabelColor: context.textColor,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(10.rf(context)),
            color: context.mainColor,
          ),
          tabs: tabTexts
              .map(
                (text) => Tab(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.rw(context)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.rf(context)),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(text),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
