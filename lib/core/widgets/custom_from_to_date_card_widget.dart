import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:flutter/material.dart';

class CustomFromToDateCardWidget extends StatelessWidget {
  const CustomFromToDateCardWidget({
    super.key,
    required this.title,
    required this.date,
    this.bordercolor,
    this.isNoTitle = true,
    this.size,
    this.calenderOntap,
  });

  final String title;
  final String date;
  final double? size;
  final Color? bordercolor;
  final bool? isNoTitle;
  final VoidCallback? calenderOntap;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isNoTitle == true) ...[
          UiUtils.textWidgetCard(
            title: title,
            context: context,
            styleType: TextStyleType.smallBold,
          ),
          SizedBox(height: 3.rh(context)),
        ],
        GestureDetector(
          onTap: calenderOntap,
          child: Container(
            width: double.infinity,
            height: size ?? 35.rh(context),
            padding: EdgeInsets.all(8.rh(context)),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.rf(context)),
              color: context.cardColor,
              border: Border.all(
                color: bordercolor ?? context.mainColor,
                width: 1.5.rw(context),
              ),
            ),
            child: Center(
              child: UiUtils.textWidgetCard(
                title: date,
                context: context,
                styleType: TextStyleType.smallBold,
                color: context.textColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
