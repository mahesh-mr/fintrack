import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum TextStyleType {
  headline0,
  headlineregular,
  largeBold,
  //10
  extraSmallRegular,
  extraSmallsemiBold,
  extraSmalBold,
  //12 w400
  smallRegular,
  smallSemiBold,
  //12 bold
  smallBold,
  mediumRegular,
  mediumSemiBold,
  mediumBold,
  errorText,
  bodyText1,
  //!======
  headline1,
  headline2,
  subtitle1,
  subtitle2,
  subtitle3,
  bodyText2,
  caption,
  overline,
  button,
  label,

  subtitleHeading,
}

class AppTextStyles {
  static TextStyle getStyle(
    BuildContext context,
    TextStyleType type, {
    Color? color,
    FontWeight? weight,
    double? fontSize,
  }) {
    final defaultColor = color ?? context.textColor;

    TextStyle buildStyle({
      required double size,
      required FontWeight fw,
      required Color clr,
    }) {
      return GoogleFonts.inter(
        textStyle: TextStyle(fontWeight: fw, fontSize: size, color: clr),
      );
    }

    switch (type) {
      //!home heading
      case TextStyleType.headline0:
        return buildStyle(
          size: fontSize ?? 17.rf(context),
          fw: weight ?? FontWeight.bold,
          clr: defaultColor,
        );
      case TextStyleType.headlineregular:
        return buildStyle(
          size: fontSize ?? 18.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: defaultColor,
        );
      //smallRegular ==10-w400
      case TextStyleType.extraSmallRegular:
        return buildStyle(
          size: fontSize ?? 10.rf(context),
          fw: weight ?? FontWeight.w400,
          clr: context.textColor,
        );
      case TextStyleType.extraSmallsemiBold:
        return buildStyle(
          size: fontSize ?? 10.rf(context),
          fw: weight ?? FontWeight.w600,
          clr: context.textColor,
        );
      case TextStyleType.extraSmalBold:
        return buildStyle(
          size: fontSize ?? 10.rf(context),
          fw: weight ?? FontWeight.bold,
          clr: context.textColor,
        );
      //smallRegular ==12-w400
      case TextStyleType.smallRegular:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: weight ?? FontWeight.w400,
          clr: defaultColor,
        );
      case TextStyleType.smallSemiBold:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: defaultColor,
        );
      //smallBold ==12-bold
      case TextStyleType.smallBold:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: weight ?? FontWeight.bold,
          clr: defaultColor,
        );
      //mediumRegular == 13 w400 textform feild
      case TextStyleType.mediumRegular:
        return buildStyle(
          size: fontSize ?? 13.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: defaultColor,
        );
      //mediumSemiBold == 13 w600
      case TextStyleType.mediumSemiBold:
        return buildStyle(
          size: fontSize ?? 13.rf(context),
          fw: weight ?? FontWeight.w600,
          clr: defaultColor,
        );
      //mediumBold == 13 bold
      case TextStyleType.mediumBold:
        return buildStyle(
          size: fontSize ?? 13.rf(context),
          fw: weight ?? FontWeight.bold,
          clr: defaultColor,
        );

      case TextStyleType.largeBold:
        return buildStyle(
          size: fontSize ?? 24.rf(context),
          fw: weight ?? FontWeight.bold,
          clr: defaultColor,
        );
      case TextStyleType.errorText:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: context.failureColor,
        );
      case TextStyleType.bodyText1:
        return buildStyle(
          size: fontSize ?? 14.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: defaultColor,
        );
      //*
      case TextStyleType.headline1:
        return buildStyle(
          size: fontSize ?? 24.rf(context),
          fw: weight ?? FontWeight.w700,
          clr: defaultColor,
        );
      case TextStyleType.headline2:
        return buildStyle(
          size: fontSize ?? 20.rf(context),
          fw: weight ?? FontWeight.w600,
          clr: defaultColor,
        );
      case TextStyleType.subtitle1:
        return buildStyle(
          size: fontSize ?? 18.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: defaultColor,
        );
      case TextStyleType.subtitle2:
        return buildStyle(
          size: fontSize ?? 16.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: defaultColor,
        );
      case TextStyleType.subtitle3:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: weight ?? FontWeight.bold,
          clr: defaultColor,
        );

      case TextStyleType.bodyText2:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: defaultColor,
        );
      case TextStyleType.caption:
        return buildStyle(
          size: fontSize ?? 11.rf(context),
          fw: weight ?? FontWeight.w300,
          clr: defaultColor,
        );
      case TextStyleType.overline:
        return buildStyle(
          size: fontSize ?? 10.rf(context),
          fw: weight ?? FontWeight.w300,
          clr: defaultColor,
        );
      case TextStyleType.button:
        return buildStyle(
          size: fontSize ?? 14.rf(context),
          fw: weight ?? FontWeight.w600,
          clr: defaultColor,
        );
      case TextStyleType.label:
        return buildStyle(
          size: fontSize ?? 13.rf(context),
          fw: weight ?? FontWeight.w500,
          clr: defaultColor,
        );

      case TextStyleType.subtitleHeading:
        return buildStyle(
          size: fontSize ?? 13.rf(context),
          fw: weight ?? FontWeight.w600,
          clr: defaultColor,
        );
    }
  }
}
