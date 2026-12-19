import 'package:fintrack/core/themes/color/app_colors.dart';
import 'package:flutter/material.dart';

//! get colors as per the theme

class AppThemeColors {
  final bool isDark;

  AppThemeColors(this.isDark);

  Color get homeframeColor =>
      isDark ? kDarkPrimaryframeColor : kLightPrimaryColor;
  Color get scaffoldGrediantOne =>
      isDark ? kDarkScaffoldColor : kLightBackgroundColor;
  Color get textColor => isDark ? kDarkTextColor : kLightTextColor;
  Color get subTextmainColor => isDark ? kDarkBorderColor : kLightGreyColor;
  Color get lightprimarySoftColor =>
      isDark ? kDarkPrimaryframeColor : kLightPrimarySoftColor;
  Color get littleContaineColor =>
      isDark ? kDarkPrimaryframeColor : kLightLittileContainerColor;

  // Color get homeradinatColor =>
  //     isDark ? kDarkPrimaryframeColor : kLightPrimarysecondColor;
  // Color get commonBodyFrameColor =>
  //     isDark ? kDarkPrimaryframeColor : kLightCardColor;
  Color get directorBodyFrameColor => isDark ? kDarkCardColor : kLightTextColor;

  Color get shimmerBaseColor =>
      isDark ? kDarkShimmerBaseColor : kLightshimmerBaseColor;
  Color get shimmerHighlightColor =>
      isDark ? kDarkShimmerHighlightColor : kLightshimmerHighlightColor;
  Color get shimmerContentColor =>
      isDark ? kLightContainerGrayColor : kLightContainerGrayColor;
  Color get mainColor => isDark ? kDarkPrimaryColor : kLightPrimaryColor;
  Color get mainContainerGradintOneColor =>
      isDark ? kDarkPrimaryColor : kLightContainerGradintColor;

  Color get cardColor => isDark ? kDarkCardColor : kLightPrimarySoftColor;

  Color get buttonForegroundColor =>
      isDark ? kDarkTextColor : kLightPrimarySoftColor;
  Color get iconcolor => isDark ? kDarkBorderColor : kLightPrimaryColor;
  Color get iconcolorTwo => isDark ? kDarkTextColor : kLightPrimaryColor;
  // Color get subTextColor => isDark ? kDarkSubTextColor : kLightSubTextColor;
  // Color get borderColor => isDark ? kDarkBorderColor : kLightBorderColor;

  Color get yellowColor => isDark ? kYellowColor : kYellowColor;
  Color get blueColor => isDark ? kBlue : kBlue;
  Color get blueColorTwo => isDark ? kBlueTwo : kBlueTwo;
  Color get toggleGreyColor => isDark ? kToggleGrey : kToggleGrey;
  Color get alertDialogColor => isDark ? kDarkPrimaryframeColor : cardColor;
  Color get failureColor => isDark ? kRedColor : kRedColor;
  Color get successColor => isDark ? kGreenColor : kGreenColor;
  Color get darkGreenColor => isDark ? kdarkGreenColor : kdarkGreenColor;
  // Color get homeCardColor => isDark ? kDarkScaffoldColor : kLightCardColor;
  Color get blackColor => isDark ? kDarkCardColor : kLightTextColor;
  Color get teethColor => isDark ? kDarkTeethColor : kDarkTeethColor;
  Color get homeGridTextColor => isDark ? kDarkTextColor : kLightPrimaryColor;
  Color get orangeColor => isDark ? kOrangeColor : kOrangeColor;

  Color get dashboardHighlightGreenColor =>
      isDark ? kDarkBorderColor : kGreenColor;
  Color get dashboardHighlightOrangeColor =>
      isDark ? kDarkBorderColor : kOrangeColor;
  Color get darkBrownColors => isDark ? darkBrownColor : darkBrownColor;

  //!directors
  Color get bottomNavColor =>
      isDark ? kDarkBottomNavColor : kDarkBottomNavColor;
  Color get directorhomeCardColor =>
      isDark ? kDirectorHomeCardColor : kDirectorHomeCardColor;
  Color get directorGreenColor =>
      isDark ? kDirectorGreenColor : kDirectorGreenColor;

  Color get directorBorderColor => isDark ? kDarkBorderColor : kDarkBorderColor;
}

extension GetColorThemeServices on BuildContext {
  //! Check if current theme is dark mode
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  //! Get the theme colors helper
  AppThemeColors get _themeColors => AppThemeColors(isDarkMode);

  //* frame colors
  Color get homeframeColor => _themeColors.homeframeColor;
  Color get scaffoldGrediantOne => _themeColors.scaffoldGrediantOne;
  Color get textColor => _themeColors.textColor;
  Color get subTextmainColor => _themeColors.subTextmainColor;
  Color get mainContainerGradintOneColor =>
      _themeColors.mainContainerGradintOneColor;
  Color get lightprimarySoftColor => _themeColors.lightprimarySoftColor;
  Color get littleContaineColor => _themeColors.littleContaineColor;

  // Color get homeradinatColor => _themeColors.homeradinatColor;
  // Color get commonBodyFrameColor => _themeColors.commonBodyFrameColor;
  //* gradient

  //* shimmer
  Color get shimmerBaseColor => _themeColors.shimmerBaseColor;
  Color get shimmerHighlightColor => _themeColors.shimmerHighlightColor;
  Color get shimmerContentColor => _themeColors.shimmerContentColor;
  //* others
  Color get mainColor => _themeColors.mainColor;
  Color get cardColor => _themeColors.cardColor;

  Color get buttonForegroundColor => _themeColors.buttonForegroundColor;
  Color get iconcolor => _themeColors.iconcolor;
  Color get iconcolorTwo => _themeColors.iconcolorTwo;
  // Color get subTextColor => _themeColors.subTextColor;
  // Color get borderColor => _themeColors.borderColor;

  Color get yellowColor => _themeColors.yellowColor;
  Color get blueColor => _themeColors.blueColor;
  Color get blueColorTwo => _themeColors.blueColorTwo;
  Color get toggleGreyColor => _themeColors.toggleGreyColor;
  Color get alertDialogColor => _themeColors.alertDialogColor;
  Color get failureColor => _themeColors.failureColor;
  Color get successColor => _themeColors.successColor;
  Color get darkGreenColor => _themeColors.darkGreenColor;

  // Color get homeCardColor => _themeColors.homeCardColor;
  Color get blackColor => _themeColors.blackColor;
  Color get teethColor => _themeColors.teethColor;
  Color get homeGridTextColor => _themeColors.homeGridTextColor;
  Color get orangeColor => _themeColors.orangeColor;
  Color get dashboardHighlightGreenColor =>
      _themeColors.dashboardHighlightGreenColor;
  Color get dashboardHighlightOrangeColor =>
      _themeColors.dashboardHighlightOrangeColor;
  Color get darkBrownColor => _themeColors.darkBrownColors;
  Color get bottomNavColor => _themeColors.bottomNavColor;

  //!directors
  Color get directorhomeCardColor => _themeColors.directorhomeCardColor;
  Color get directorBodyFrameColor => _themeColors.directorBodyFrameColor;
  Color get directorGreenColor => _themeColors.directorGreenColor;
  Color get directorBorderColor => _themeColors.directorBorderColor;
}
