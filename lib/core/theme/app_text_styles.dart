import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Shared typography tokens. Use AppText with these semantic styles.
abstract final class AppTextStyles {
  AppTextStyles._();

  static const TextStyle logoFallback = TextStyle(
    color: AppColors.splash.logoFallback,
    fontSize: 48,
    height: 0.98,
    fontWeight: FontWeight.w900,
  );
  static const TextStyle heading = TextStyle(
    color: AppColors.onboarding.title,
    fontSize: 27,
    fontWeight: FontWeight.w900,
  );
  static const TextStyle urduHeading = TextStyle(
    color: AppColors.onboarding.title,
    fontSize: 23,
    fontWeight: FontWeight.w800,
  );
  static const TextStyle body = TextStyle(
    color: AppColors.onboarding.description,
    fontSize: 16,
    height: 1.45,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w800,
  );
  static const TextStyle caption = TextStyle(
    color: AppColors.splash.navy,
    fontSize: 12,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle splashTagline = TextStyle(
    color: AppColors.splash.tagline,
    fontSize: 15,
    height: 1.15,
    fontWeight: FontWeight.w900,
  );
}