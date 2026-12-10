import 'package:flutter/material.dart';

/// All UI colors are centralized here, grouped by feature.
abstract final class AppColors {
  AppColors._();
  static const splash = SplashColors();
  static const onboarding = OnboardingColors();
  static const common = CommonColors();
}

class SplashColors {
  const SplashColors();
  final Color skyTop = const Color(0xFF55B9F5);
  final Color skyBottom = const Color(0xFFEAF8FF);
  final Color navy = const Color(0xFF21105F);
  final Color progressTrack = const Color(0xFFB9DDEB);
  final Color progressFill = const Color(0xFFFFC928);
  final Color cloud = const Color(0xD1FFFFFF);
  final Color cloudShadow = const Color(0x1A398DC5);
  final Color brandingPill = const Color(0xFFFFD52A);
  final Color shadow = const Color(0x334B2A85);
  final Color tagline = const Color(0xFF21105F);
  final Color logoFallback = const Color(0xFF21105F);
}

class OnboardingColors {
  const OnboardingColors();
  final Color title = const Color(0xFF21105F);
  final Color description = const Color(0xFF4C4770);
  final Color button = const Color(0xFF8128D5);
  final Color buttonText = const Color(0xFFFFFFFF);
  final Color activeIndicator = const Color(0xFFFFC928);
  final Color inactiveIndicator = const Color(0xFFB9DDEB);
  final Color skipText = const Color(0xFF21105F);
}

class CommonColors {
  const CommonColors();
  final Color white = Colors.white;
  final Color transparent = Colors.transparent;
}