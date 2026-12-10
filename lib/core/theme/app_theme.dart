import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

abstract final class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.splash.skyBottom,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.onboarding.button,
          brightness: Brightness.light,
          primary: AppColors.onboarding.button,
          secondary: AppColors.splash.progressFill,
        ),
        fontFamily: 'Nunito',
      );
}