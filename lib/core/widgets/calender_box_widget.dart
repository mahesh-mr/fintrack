import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';

import '../constants/assets/const_svg.dart';
import '../themes/text/app_text.dart';
import '../utils/ui_utils.dart';

class CalenderBoxWidget extends StatelessWidget {
  const CalenderBoxWidget({
    super.key,
    required this.date,
    this.isExpensses = false,
    this.height,
  });

  final String date;
  final bool isExpensses;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 50.rh(context),
      width: double.infinity,
      padding: EdgeInsets.all(8.rf(context)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.rf(context)),
        color: context.cardColor,
        border: Border.all(color: context.textColor, width: 2.rw(context)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isExpensses == false) const Spacer(),
          UiUtils.textWidgetCard(
            title: date,
            context: context,
            styleType: TextStyleType.bodyText1,
            color: context.textColor,
          ),
          const Spacer(),
          UiUtils.getSvg(ConstSvgIcons.calender, color: context.iconcolor),
        ],
      ),
    );
  }
}
