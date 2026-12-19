import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';

import '../utils/ui_utils.dart';

class ExpenseDataCardWidget extends StatelessWidget {
  const ExpenseDataCardWidget({
    super.key,
    required this.image,
    required this.title,
    required this.amount,
  });

  final String image;
  final String title;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 20.rw(context),
          child: Center(
            child: UiUtils.getSvg(
              color: context.iconcolor,
              image,
              height: 15.rh(context),
              width: 15.rw(context),
            ),
          ),
        ),
        SizedBox(width: 10.rw(context)),
        UiUtils.textWidgetCard(
          title: title == "null" ? "N/A" : title,
          context: context,
          styleType: TextStyleType.bodyText2,
          fw: FontWeight.w400,
          color: context.textColor,
        ),
        const Spacer(),
        UiUtils.textWidgetCard(
          title: "₹ $amount",
          context: context,
          styleType: TextStyleType.bodyText2,
          fw: FontWeight.w400,
          color: context.textColor,
        ),
      ],
    );
  }
}
