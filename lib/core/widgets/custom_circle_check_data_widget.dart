import 'package:fintrack/core/constants/assets/const_svg.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:flutter/material.dart';

class CustomCircleCheckDataWidget extends StatelessWidget {
  const CustomCircleCheckDataWidget({super.key, required this.status});

  final int status;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        UiUtils.getSvg(ConstSvgIcons.approved),
        SizedBox(width: 8.rw(context)),
        UiUtils.textWidgetCard(
          title: "Created",
          context: context,
          styleType: TextStyleType.bodyText2,
          fw: FontWeight.w600,
          color: context.textColor,
        ),
        SizedBox(width: 8.rw(context)),
        Container(
          width: 20.rw(context),
          height: 2.rh(context),
          color: context.textColor,
        ),
        SizedBox(width: 8.rw(context)),
        UiUtils.getSvg(ConstSvgIcons.approved),
        SizedBox(width: 8.rw(context)),
        UiUtils.textWidgetCard(
          title: "Reviewed",
          context: context,
          styleType: TextStyleType.bodyText2,
          fw: FontWeight.w600,
          color: context.textColor,
        ),
        SizedBox(width: 8.rw(context)),
        Container(
          width: 20.rw(context),
          height: 2.rh(context),
          color: context.textColor,
        ),
        SizedBox(width: 8.rw(context)),
        UiUtils.getSvg(
          status == 0
              ? ConstSvgIcons.pending
              : status == 1
              ? ConstSvgIcons.approved
              : ConstSvgIcons.rejected,
        ),
        SizedBox(width: 8.rw(context)),
        UiUtils.textWidgetCard(
          title: status == 0
              ? "Pending"
              : status == 1
              ? "Approved"
              : "Rejected",
          context: context,
          styleType: TextStyleType.bodyText2,
          fw: FontWeight.w600,
          color: context.textColor,
        ),
      ],
    );
  }
}
