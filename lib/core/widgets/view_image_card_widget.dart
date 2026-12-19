import 'package:fintrack/core/constants/assets/const_svg.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';

import '../utils/ui_utils.dart';

class ViewImageCardWidget extends StatelessWidget {
  const ViewImageCardWidget({super.key, required this.ontap});

  final VoidCallback ontap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Row(
        children: [
          Container(
            height: 35.rh(context),
            width: 35.rh(context),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.rf(context)),
              color: context.cardColor,
              border: Border.all(
                color: context.textColor,
                width: 1.rw(context),
              ),
            ),
            padding: EdgeInsets.all(8.rh(context)),
            child: UiUtils.getSvg(ConstSvgIcons.images),
          ),
          SizedBox(width: 10.rw(context)),
          Expanded(
            child: Container(
              height: 35.rh(context),
              padding: EdgeInsets.all(4.rh(context)),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.rf(context)),
                color: context.cardColor,
                border: Border.all(
                  color: context.textColor,
                  width: 1.rw(context),
                ),
              ),
              child: Center(
                child: Text(
                  "View Image",
                  style: TextStyle(
                    fontSize: 14.rf(context),
                    fontWeight: FontWeight.w600,
                    color: context.textColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
