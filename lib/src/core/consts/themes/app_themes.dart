import 'package:flutter/material.dart';
import 'package:uzum_market_project/src/core/consts/colors/app_colors.dart';

class AppThemes {
  static final light = ThemeData(
    scaffoldBackgroundColor: AppColors.white,
    colorScheme: ColorScheme.light(primary: AppColors.primary),
  );
  static final dark = ThemeData(
    scaffoldBackgroundColor: AppColors.black,
    colorScheme: ColorScheme.dark(primary: AppColors.primary),
  );
}
