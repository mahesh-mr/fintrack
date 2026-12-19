import 'package:fintrack/controller/controller/imagepicker_provider.dart/image_picker_provider.dart';
import 'package:fintrack/core/constants/assets/const_svg.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomSelectedImagesListWidget extends StatelessWidget {
  final String title;
  final double? sizedboxheight;
  final String? slotKey;
  final bool isTextVisible;
  const CustomSelectedImagesListWidget({
    super.key,
    this.title = "Uploaded files",
    this.sizedboxheight,
    this.slotKey,
    this.isTextVisible = true,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ImagePickerProvider>(
      builder: (context, imageVm, child) {
        if (slotKey != null) {
          final isSlotCompressing = imageVm.isCompressingForSlot(slotKey!);
          final slotImage = imageVm.getSlotImage(slotKey!);
          if (!isSlotCompressing && slotImage == null) {
            return const SizedBox.shrink();
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isTextVisible == true) ...[
                UiUtils.textWidgetCard(
                  title: title,
                  context: context,
                  styleType: TextStyleType.subtitleHeading,
                ),
                SizedBox(height: sizedboxheight ?? 10.rh(context)),
              ],

              Container(
                margin: EdgeInsets.symmetric(horizontal: 3.rw(context)),
                padding: EdgeInsetsDirectional.all(8.rh(context)),
                width: double.infinity,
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
                child: Column(
                  children: [
                    if (isSlotCompressing)
                      _buildSlotLoadingSection(context, imageVm, slotKey!),
                    if (slotImage != null)
                      SizedBox(
                        height: 25.rh(context),
                        width: double.infinity,
                        child: Row(
                          children: [
                            UiUtils.getSvg(
                              ConstSvgIcons.images,
                              color: context.iconcolor,
                              height: 17.rh(context),
                            ),
                            SizedBox(width: 5.rw(context)),
                            UiUtils.textWidgetCard(
                              title: imageVm.getSlotShortFileName(slotKey!),
                              context: context,
                              styleType: TextStyleType.smallSemiBold,
                              color: context.textColor,
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () => imageVm.removeSlotImage(slotKey!),
                              child: UiUtils.getSvg(
                                ConstSvgIcons.close,
                                height: 10.rh(context),
                                color: context.iconcolor,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        }

        if (imageVm.isCompressing || imageVm.selectedImages.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isTextVisible == true) ...[
                UiUtils.textWidgetCard(
                  title: title,
                  context: context,
                  styleType: TextStyleType.subtitleHeading,
                ),
                SizedBox(height: sizedboxheight ?? 10.rh(context)),
              ],
              Container(
                margin: EdgeInsets.symmetric(horizontal: 3.rw(context)),
                padding: EdgeInsetsDirectional.all(10.rh(context)),
                width: double.infinity,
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
                child: Column(
                  children: [
                    // Unified Compression Loading Section
                    if (imageVm.isCompressing)
                      _buildLoadingSection(context, imageVm),
                    ...List.generate(imageVm.selectedImages.length, (index) {
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index == imageVm.selectedImages.length - 1
                              ? 0
                              : 10.rh(context),
                        ),
                        child: SizedBox(
                          height: 25.rh(context),
                          width: double.infinity,
                          child: Row(
                            children: [
                              UiUtils.getSvg(
                                ConstSvgIcons.images,
                                color: context.iconcolor,
                                height: 17.rh(context),
                              ),
                              SizedBox(width: 5.rw(context)),
                              UiUtils.textWidgetCard(
                                title: imageVm.getDisplayFileName(index),
                                context: context,
                                styleType: TextStyleType.smallSemiBold,
                                color: context.textColor,
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: () => imageVm.removeImage(index),
                                child: UiUtils.getSvg(
                                  ConstSvgIcons.delete,
                                  height: 17.rh(context),
                                  color: context.iconcolor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildLoadingSection(
    BuildContext context,
    ImagePickerProvider imageVm,
  ) {
    String displayLabel = "Compressing image...";
    if (imageVm.currentlyCompressingIndex > 0) {
      displayLabel =
          "Compressing Image ${imageVm.indexToWord(imageVm.currentlyCompressingIndex)}...";
    } else if (imageVm.currentlyCompressingFileName != null) {
      displayLabel = "Compressing ${imageVm.currentlyCompressingFileName}...";
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(displayLabel),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: UiUtils.textWidgetCard(
                color: context.textColor,
                title: "${imageVm.compressPercentage}%",
                context: context,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: LinearProgressIndicator(
            borderRadius: BorderRadius.circular(10.rf(context)),
            value: imageVm.compressPercentage / 100,
            backgroundColor: context.textColor.withValues(alpha: 0.6),
            valueColor: AlwaysStoppedAnimation<Color>(context.mainColor),
            minHeight: 6,
          ),
        ),
        SizedBox(height: 10.rh(context)),
      ],
    );
  }

  Widget _buildSlotLoadingSection(
    BuildContext context,
    ImagePickerProvider imageVm,
    String slotKey,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Compressing image..."),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: UiUtils.textWidgetCard(
                color: context.textColor,
                title: "${imageVm.getSlotCompressPercentage(slotKey)}%",
                context: context,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: LinearProgressIndicator(
            borderRadius: BorderRadius.circular(10.rf(context)),
            value: imageVm.getSlotCompressPercentage(slotKey) / 100,
            backgroundColor: context.textColor.withValues(alpha: 0.6),
            valueColor: AlwaysStoppedAnimation<Color>(context.mainColor),
            minHeight: 6,
          ),
        ),
        SizedBox(height: 10.rh(context)),
      ],
    );
  }
}
