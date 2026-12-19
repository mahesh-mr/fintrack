import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:fintrack/core/widgets/body_frame_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BodyFrameWidget(
      greeting: 'Good Morning',
      title: "Personal space",
      widget: Column(
        children: [
          Container(
            padding: EdgeInsets.all(15.rh(context)),
            decoration: BoxDecoration(
              color: context.mainColor,
              gradient: LinearGradient(
                colors: [
                  context.mainContainerGradintOneColor,
                  context.mainColor,
                ],
                end: Alignment.bottomRight,
                begin: Alignment.topLeft,
              ),
              borderRadius: BorderRadius.circular(18.rf(context)),
            ),
            child: Column(
              spacing: 8.rh(context),
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UiUtils.textWidgetCard(
                  title: 'Total liquid balance',
                  context: context,
                  styleType: TextStyleType.mediumRegular,
                  fz: 13.rf(context),
                  color: context.lightprimarySoftColor,
                ),
                UiUtils.textWidgetCard(
                  title: '₹1,24,500.00',
                  context: context,
                  styleType: TextStyleType.headline0,
                  fz: 32.rf(context),
                  color: context.lightprimarySoftColor,
                ),
                Row(
                  spacing: 10.rw(context),
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(10.rh(context)),
                        decoration: BoxDecoration(
                          color: context.littleContaineColor,

                          borderRadius: BorderRadius.circular(10.rf(context)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UiUtils.textWidgetCard(
                              title: '↓ Income',
                              context: context,
                              styleType: TextStyleType.smallRegular,

                              color: context.lightprimarySoftColor,
                            ),
                            UiUtils.textWidgetCard(
                              title: '₹85,000',
                              context: context,
                              styleType: TextStyleType.mediumSemiBold,

                              color: context.lightprimarySoftColor,
                            ),
                          ],
                        ),
                      ),
                    ),

                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(10.rh(context)),
                        decoration: BoxDecoration(
                          color: context.littleContaineColor,

                          borderRadius: BorderRadius.circular(10.rf(context)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UiUtils.textWidgetCard(
                              title: '↑ Expenses',
                              context: context,
                              styleType: TextStyleType.smallRegular,

                              color: context.lightprimarySoftColor,
                            ),
                            UiUtils.textWidgetCard(
                              title: '₹32,400',
                              context: context,
                              styleType: TextStyleType.mediumSemiBold,

                              color: context.lightprimarySoftColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                UiUtils.textWidgetCard(
                  title: 'Net cash flow +₹52,600 · Dec 2026',
                  context: context,
                  styleType: TextStyleType.smallRegular,

                  color: context.lightprimarySoftColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
//!
