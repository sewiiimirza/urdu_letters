import 'package:flutter/material.dart';

/// All application colors live here. Add a section for each new feature.
abstract final class AppColors {
  AppColors._();

  static const shared = SharedColors();
  static const splash = SplashColors();
  static const onboarding = OnboardingColors();
}

class SharedColors {
  const SharedColors();

  final Color white = Colors.white;
  final Color transparent = Colors.transparent;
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
  final Color logoFallback = const Color(0xFF21105F);
  final Color tagline = const Color(0xFF21105F);
  final Color shadow = const Color(0x334B2A85);
}

class OnboardingColors {
  const OnboardingColors();

  final Color title = const Color(0xFF21105F);
  final Color description = const Color(0xFF4C4770);
  final Color primaryButton = const Color(0xFF8128D5);
  final Color primaryButtonText = const Color(0xFFFFFFFF);
  final Color inactiveDot = const Color(0xFFB9DDEB);
  final Color activeDot = const Color(0xFFFFC928);
  final Color skipText = const Color(0xFF21105F);
  final Color pageSurface = const Color(0xFFFFFFFF);
}