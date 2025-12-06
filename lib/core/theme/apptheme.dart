import 'package:flutter/material.dart';
import 'colors.dart';

class Apptheme {
  final apptheme = ThemeData(
    tooltipTheme: TooltipThemeData(
      textStyle: TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(color: AppColors.white),
    ),
    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      secondary: AppColors.secondary,
      surface: AppColors.white,
      onSurface: AppColors.black,
    ),
  );
}
