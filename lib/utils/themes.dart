import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppThemes {
  static final light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryOrange,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: AppColors.backgroundColor(Brightness.light),
    cardColor: AppColors.cardBackground(Brightness.light),
    dividerColor: AppColors.dividerColor(Brightness.light),
    useMaterial3: true,
  );

  static final dark = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryOrange,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: AppColors.backgroundColor(Brightness.dark),
    cardColor: AppColors.cardBackground(Brightness.dark),
    dividerColor: AppColors.dividerColor(Brightness.dark),
    useMaterial3: true,
  );
}
