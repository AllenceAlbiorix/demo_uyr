import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';

import 'app_colors.dart';
import 'app_text_style.dart';

/// Light theme
final ThemeData appTheme = ThemeData(
  cardTheme: CardThemeData(
    color: AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // Circular corners
      side: const BorderSide(
        color: AppColors.inputBorderColor, // Border color
        width: 1.0, // Border width
      ),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(
          5), // 👈 Makes border circular while keeping box square
    ),
    side: const BorderSide(
      color: AppColors.unselectedCheckBoxColor,
      width: 1.5,
    ),
    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primaryLightColor; // Fill when selected
      }
      return AppColors.unselectedCheckBoxColor; // No fill when unselected
    }),
    checkColor:
        WidgetStateProperty.all(Colors.white), // Color of the check mark
    splashRadius: 20,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    visualDensity: VisualDensity.compact,
  ),
  appBarTheme: AppBarTheme(
    color: AppColors.primaryLightColor,
    elevation: 2,
    toolbarTextStyle: const TextTheme(
      titleLarge: AppTextStyle.xxxLargeBlack,
    ).bodyMedium,
    titleTextStyle: const TextTheme(titleLarge: AppTextStyle.xxxLargeBlack)
        .titleLarge!
        .copyWith(color: AppColors.white, fontWeight: FontWeight.bold),
    systemOverlayStyle: SystemUiOverlayStyle.light,
    iconTheme: IconThemeData(color: AppColors.white),
  ),
  fontFamily: fontFamily,
  scaffoldBackgroundColor: AppColors.white,
  floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryLightColor,
      foregroundColor: AppColors.white),
  bottomAppBarTheme: const BottomAppBarThemeData(
    color: AppColors.primaryLightColor,
    shape: CircularNotchedRectangle(),
  ),
  iconTheme:
      const IconThemeData(color: AppColors.appbarLightTextColor, size: 25),
  textTheme: const TextTheme(
    headlineLarge: AppTextStyle.xxxLargeBlack,
    headlineMedium: AppTextStyle.xLargeBlack,
    headlineSmall: AppTextStyle.smallBlack,
    titleLarge: AppTextStyle.titleMedium,
    titleMedium: AppTextStyle.titleMedium,
    titleSmall: AppTextStyle.smallBlack,
    bodyLarge: AppTextStyle.largeBlack,
    bodyMedium: AppTextStyle.mediumBlack,
    labelLarge: AppTextStyle.largeBlack, // Label styles added here
    labelMedium: AppTextStyle.labelMedium,
    labelSmall: AppTextStyle.smallBlack,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryLightColor,
      foregroundColor: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 12.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  ),
  canvasColor: AppColors.white,
  colorScheme: ColorScheme.light(
      brightness: Brightness.light,
      primary: AppColors.primaryLightColor,
      secondary: AppColors.white,
      surface: AppColors.white,
      background: AppColors.white,
      onPrimary: AppColors.headLineLightText,
      onSecondary: AppColors.bodyLightText,
      error: Colors.red,
      errorContainer: AppColors.white),
  inputDecorationTheme: InputDecorationTheme(
      fillColor: AppColors.transparent,
      labelStyle: const TextStyle(color: AppColors.inputTextColor),
      hintStyle: TextStyle(
          color: AppColors.inputTextColor,
          fontSize: 12,
          fontWeight: FontWeight.bold),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 10.0, vertical: 13.0),
      suffixIconColor: AppColors.black,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide:
              const BorderSide(color: AppColors.inputBorderColor, width: 1)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide:
              const BorderSide(color: AppColors.inputBorderColor, width: 1)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide:
              const BorderSide(color: AppColors.inputBorderColor, width: 1)),
      errorMaxLines: 3),
  dialogTheme: DialogThemeData(backgroundColor: AppColors.lightGray),
);

/// Dark theme
final ThemeData darkAppTheme = ThemeData(
  cardTheme: CardThemeData(
    color: AppColors.cardDarkBg,
  ),
  appBarTheme: AppBarTheme(
      shadowColor: AppColors.white,
      color: AppColors.appbarDarkBGColor,
      elevation: 0,
      toolbarTextStyle: const TextTheme(
        titleLarge: AppTextStyle.xxxLargeWhite,
      ).bodyLarge,
      titleTextStyle: const TextTheme(
        titleLarge: AppTextStyle.xxxLargeWhite,
      ).titleLarge!.copyWith(color: AppColors.appbarDarkTextColor),
      systemOverlayStyle: SystemUiOverlayStyle.light,
      iconTheme: IconThemeData(color: AppColors.appbarDarkTextColor)),
  fontFamily: fontFamily,
  scaffoldBackgroundColor: AppColors.scaffoldDarkBGColor,
  iconTheme:
      const IconThemeData(color: AppColors.appbarDarkTextColor, size: 25),
  textTheme: const TextTheme(
    headlineLarge: AppTextStyle.xxxLargeWhite,
    headlineMedium: AppTextStyle.xLargeWhite,
    titleMedium: AppTextStyle.xSmallWhite,
    titleSmall: AppTextStyle.smallWhite,
    bodyLarge: AppTextStyle.largeWhite,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryLightColor,
      padding: EdgeInsets.symmetric(
        horizontal: 50.w,
        vertical: 12.h,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  ),
  canvasColor: AppColors.appbarDarkBGColor,
  colorScheme: ColorScheme.dark(
      brightness: Brightness.dark,
      primary: AppColors.primaryDarkColor,
      secondary: AppColors.secondaryDarkColor,
      surface: AppColors.appbarDarkBGColor,
      background: AppColors.appbarDarkBGColor,
      onPrimary: AppColors.headLineDarkText,
      onSecondary: AppColors.bodyDarkText,
      error: Colors.red,
      errorContainer: AppColors.appbarDarkBGColor),
  inputDecorationTheme: InputDecorationTheme(
    contentPadding: EdgeInsets.symmetric(
      horizontal: 10.w,
    ),
    filled: true,
    suffixIconColor: AppColors.white,
    fillColor: AppColors.transparent,
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.sp),
        borderSide: const BorderSide(color: AppColors.lightGray, width: 1)),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.sp),
        borderSide: const BorderSide(color: AppColors.lightGray, width: 1)),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.sp),
        borderSide: const BorderSide(color: AppColors.lightGray, width: 1)),
    errorMaxLines: 3,
  ),
  dialogTheme: DialogThemeData(backgroundColor: AppColors.primaryLightColor),
);
