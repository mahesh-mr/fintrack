// ignore_for_file: must_be_immutable
import 'dart:io';

import 'package:fintrack/core/utils/mesurements.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../themes/text/app_text.dart';
import '../themes/color/color_theme_genarator.dart';
import '../utils/ui_utils.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final bool centerTitle;
  List<Widget>? actionWidgets;
  VoidCallback? onBackButtonPressed;
  bool automaticallyImplyLeading;
  Color? backgroundColor;

  CustomAppBarWidget({
    super.key,
    required this.title,
    this.centerTitle = true,
    this.actionWidgets,
    this.onBackButtonPressed,
    this.backgroundColor,
    this.automaticallyImplyLeading = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      //?? Colors.transparent,
      automaticallyImplyLeading: automaticallyImplyLeading,
      title: UiUtils.textWidgetCard(
        title: title,
        context: context,
        color: context.textColor,
        styleType: TextStyleType.headline1,
      ),
      centerTitle: centerTitle,
      actions: actionWidgets,
      leading: automaticallyImplyLeading
          ? IconButton(
              onPressed:
                  onBackButtonPressed ??
                  () {
                    context.pop();
                  },
              icon: Icon(
                Platform.isIOS ? Icons.arrow_back_ios : Icons.arrow_back,
                color: context.textColor,
                size: 20.rf(context),
              ),
            )
          : null,
      scrolledUnderElevation: 0.0,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
