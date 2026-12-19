// ignore_for_file: prefer_const_constructors

import 'package:fintrack/core/constants/assets/const_svg.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:flutter/material.dart';

class UploadCardWidget extends StatelessWidget {
  const UploadCardWidget({
    super.key,
    required this.ontap,
    this.isColumOrRow = false,
    this.title,
  });
  final VoidCallback ontap;
  final bool isColumOrRow;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsetsDirectional.all(10.rh(context)),
        width: double.infinity,
        decoration: BoxDecoration(
          color: context.cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              offset: Offset(0, 0),
              blurRadius: 3,
              spreadRadius: 3,
            ),
          ],
          border: Border.all(color: context.textColor),
          borderRadius: BorderRadius.circular(10.rf(context)),
        ),
        child: isColumOrRow
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UiUtils.getSvg(
                    ConstSvgIcons.upload,
                    height: 20.rh(context),
                    color: context.iconcolor,
                  ),
                  SizedBox(width: 10.rw(context)),
                  UiUtils.textWidgetCard(
                    title: title ?? "Click to upload image",
                    context: context,
                    styleType: TextStyleType.smallRegular,
                    color: context.iconcolor,
                  ),
                  // UiUtils.textWidgetCard(
                  //   title: "(Maximum size: 2MB)",
                  //   context: context,
                  //   styleType: TextStyleType.extraSmallRegular,
                  //   fw: FontWeight.w500,
                  //   color: context.subTextmainColor,
                  // ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 20.rh(context),
                    width: 20.rh(context),
                    padding: EdgeInsets.all(4.rh(context)),
                    decoration: BoxDecoration(
                      border: Border.all(color: context.mainColor, width: .5),
                      borderRadius: BorderRadius.circular(5.rf(context)),
                    ),
                    child: UiUtils.getSvg(
                      ConstSvgIcons.upload,
                      height: 22.rh(context),
                      color: context.iconcolor,
                    ),
                  ),

                  SizedBox(height: 5.rh(context)),
                  UiUtils.textWidgetCard(
                    title: title ?? "Click to upload image",
                    context: context,
                    styleType: TextStyleType.bodyText1,
                    fw: FontWeight.w500,
                    color: context.iconcolor,
                  ),
                  UiUtils.textWidgetCard(
                    title: "(Maximum size: 2MB)",
                    context: context,
                    styleType: TextStyleType.bodyText1,
                    fw: FontWeight.w500,
                    color: context.textColor,
                  ),
                ],
              ),
      ),
    );
  }
}
