import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Central source for font families and all application typography.
///
/// Keep font-family configuration here. The app currently uses Flutter's
/// platform default fonts because no custom font assets are registered yet.
/// When local fonts are added, update these two values in this one place.
abstract final class AppTypography {
  AppTypography._();

  static const String? englishFontFamily = null;
  static const String? urduFontFamily = null;

  static const TextStyle logoFallback = TextStyle(
    fontFamily: englishFontFamily,
    color: AppColors.splash.logoFallback,
    fontSize: 48,
    height: 0.98,
    fontWeight: FontWeight.w900,
  );

  static const TextStyle heading = TextStyle(
    fontFamily: englishFontFamily,
    color: AppColors.onboarding.title,
    fontSize: 27,
    fontWeight: FontWeight.w900,
  );

  static const TextStyle urduHeading = TextStyle(
    fontFamily: urduFontFamily,
    color: AppColors.onboarding.title,
    fontSize: 23,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle body = TextStyle(
    fontFamily: englishFontFamily,
    color: AppColors.onboarding.description,
    fontSize: 16,
    height: 1.45,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle button = TextStyle(
    fontFamily: englishFontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: englishFontFamily,
    color: AppColors.splash.navy,
    fontSize: 12,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle homeHeroTitle = TextStyle(
    fontFamily: englishFontFamily,
    color: AppColors.home.heroText,
    fontSize: 27,
    fontWeight: FontWeight.w900,
    shadows: [Shadow(color: Color(0x668A69B8), blurRadius: 5, offset: Offset(0, 3))],
  );

  static const TextStyle homeHeroSubtitle = TextStyle(
    fontFamily: englishFontFamily,
    color: AppColors.home.heroSubtitle,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    shadows: [Shadow(color: Color(0x55FFFFFF), blurRadius: 3, offset: Offset(0, 1))],
  );

  static const TextStyle splashTagline = TextStyle(
    fontFamily: englishFontFamily,
    color: AppColors.splash.tagline,
    fontSize: 15,
    height: 1.15,
    fontWeight: FontWeight.w900,
  );
}
