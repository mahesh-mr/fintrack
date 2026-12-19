import 'package:fintrack/core/constants/assets/const_svg.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:flutter/material.dart';

class CustomErrorShowWidget extends StatelessWidget {
  const CustomErrorShowWidget({
    super.key,
    required this.errorMessage,
    this.onRetry,
    this.isNetworkError = false,
  });

  final String errorMessage;
  final bool isNetworkError;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.rw(context),
          vertical: 20.rh(context),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            UiUtils.getSvg(
              isNetworkError ? ConstSvgIcons.close : ConstSvgIcons.errorImage,
              height: 150.rh(context),
              width: 150.rw(context),
            ),
            SizedBox(height: 10.rh(context)),
            UiUtils.textWidgetCard(
              title: isNetworkError
                  ? "No Internet Connection.\nPlease check your network."
                  : errorMessage,
              context: context,
              styleType: TextStyleType.mediumRegular,
              fw: FontWeight.w400,
              fz: 16.rf(context),
              color: context.failureColor,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10.rh(context)),
            if (onRetry != null)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.cardColor,
                ),
                onPressed: onRetry,
                child: UiUtils.textWidgetCard(
                  title: "Retry",
                  context: context,
                  styleType: TextStyleType.mediumRegular,
                  fw: FontWeight.bold,
                  fz: 12.rf(context),
                  color: context.textColor,
                  maxLines: 2,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
