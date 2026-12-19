import 'package:fintrack/core/constants/assets/const_svg.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:flutter/material.dart';

class MultipleImageUploadWidget extends StatelessWidget {
  const MultipleImageUploadWidget({super.key, required this.provider});

  final dynamic provider;

  @override
  Widget build(BuildContext context) {
    if (provider.images.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UiUtils.textWidgetCard(
          title: "Uploaded files",
          context: context,
          styleType: TextStyleType.bodyText1,
          fw: FontWeight.w600,
          color: context.textColor,
        ),
        SizedBox(height: 10.rh(context)),
        Container(
          padding: EdgeInsetsDirectional.all(10.rh(context)),
          width: double.infinity,
          constraints: BoxConstraints(maxHeight: 300.rh(context)),
          decoration: BoxDecoration(
            color: context.cardColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                offset: const Offset(0, 0),
                blurRadius: 3,
                spreadRadius: 3,
              ),
            ],
            border: Border.all(color: context.textColor),
            borderRadius: BorderRadius.circular(10.rf(context)),
          ),
          child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              itemBuilder: (context, index) {
                final isCompleted =
                    index < provider.imageCompressionStatus.length
                    ? provider.imageCompressionStatus[index]
                    : false;
                final progress = index < provider.individualProgress.length
                    ? provider.individualProgress[index]
                    : 0.0;

                return Column(
                  children: [
                    isCompleted
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 2.rh(context)),
                                child: Container(
                                  height: 17.rh(context),
                                  width: 17.rh(context),
                                  padding: EdgeInsets.all(4.rh(context)),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: context.mainColor,
                                      width: .5,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      5.rf(context),
                                    ),
                                  ),
                                  child: UiUtils.getSvg(
                                    ConstSvgIcons.images,
                                    color: context.iconcolor,
                                    height: 15.rh(context),
                                  ),
                                ),
                              ),
                              SizedBox(width: 5.rw(context)),
                              Expanded(
                                child: UiUtils.textWidgetCard(
                                  title: provider.getShortFileName(index),
                                  context: context,
                                  styleType: TextStyleType.bodyText2,
                                  color: context.textColor,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(width: 8.rw(context)),
                              SizedBox(
                                width: 24.rw(context),
                                height: 24.rh(context),
                                child: isCompleted
                                    ? GestureDetector(
                                        onTap: () =>
                                            provider.removeImage(index),
                                        child: Center(
                                          child: UiUtils.getSvg(
                                            ConstSvgIcons.delete,
                                            height: 17.rh(context),
                                            width: 17.rw(context),
                                            color: context.mainColor,
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 2.rh(context)),
                                child: Container(
                                  height: 17.rh(context),
                                  width: 17.rh(context),
                                  padding: EdgeInsets.all(4.rh(context)),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: context.mainColor,
                                      width: .5,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      5.rf(context),
                                    ),
                                  ),
                                  child: UiUtils.getSvg(
                                    ConstSvgIcons.images,
                                    color: context.iconcolor,
                                    height: 15.rh(context),
                                  ),
                                ),
                              ),
                              SizedBox(width: 5.rw(context)),
                              Expanded(
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  child: LinearProgressIndicator(
                                    borderRadius: BorderRadius.circular(
                                      10.rf(context),
                                    ),
                                    value: progress / 100,
                                    backgroundColor: context.textColor
                                        .withValues(alpha: 0.6),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      context.mainColor,
                                    ),
                                    minHeight: 6,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.rw(context)),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: UiUtils.textWidgetCard(
                                  color: context.textColor,
                                  title: "${progress.toStringAsFixed(0)}%",
                                  context: context,
                                ),
                              ),
                              SizedBox(width: 8.rw(context)),
                            ],
                          ),
                  ],
                );
              },
              separatorBuilder: (context, index) => Padding(
                padding: EdgeInsets.symmetric(vertical: 4.rh(context)),
                child: Divider(
                  height: 1.rh(context),
                  thickness: 0.5.rw(context),
                  color: context.directorBorderColor.withValues(alpha: 0.3),
                ),
              ),
              itemCount: provider.images.length,
            ),
          ),
        ),
      ],
    );
  }
}
