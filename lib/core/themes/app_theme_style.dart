import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/text/app_text.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeStyle {
  static ThemeData appThemeStyle(BuildContext context, bool isDarkTheme) {
    final colors = AppThemeColors(isDarkTheme);
    return ThemeData(
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: colors.cardColor,
      textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.cardColor,
        iconTheme: IconThemeData(size: 14.rf(context), color: colors.mainColor),
        centerTitle: false,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          textStyle: AppTextStyles.getStyle(
            context,
            TextStyleType.headline1,
            color: colors.textColor,
          ),
        ),
      ),
    );
  }
}
