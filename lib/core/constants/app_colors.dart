import 'package:flutter/material.dart';

/// All UI colors are centralized here, grouped by feature.
abstract final class AppColors {
  AppColors._();
  static const splash = SplashColors();
  static const onboarding = OnboardingColors();
  static const common = CommonColors();
  static const home = HomeColors();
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

class HomeColors {
  const HomeColors();
  final Color text = const Color(0xFF21105F);
  final Color mutedText = const Color(0xFF68658A);
  final Color icon = const Color(0xFF6D35B5);
  final Color cardSurface = const Color(0xEAF7FDFF);
  final Color bannerSurface = const Color(0xE6DFF4FF);
  final Color settingsSurface = const Color(0xFFFFFFFF);
  final Color settingsShadow = const Color(0x333B72A8);
  final Color cardShadowColor = const Color(0x66345F91);
  final Color cardHighlightBorder = const Color(0xBFFFFFFF);
  final Color iconBubble = const Color(0x99FFFFFF);
  final List<BoxShadow> iconBubbleShadow = const [BoxShadow(color: Color(0x33345F91), blurRadius: 10, offset: Offset(0, 4))];
  final List<Color> lessonCardColors = const [
    Color(0xFFFFE6A8), Color(0xFFFFDCEB), Color(0xFFDDF2FF), Color(0xFFE5F8D8),
  ];
  final List<Color> lessonCardHighlights = const [
    Color(0xFFFFF3D2), Color(0xFFFFEEF5), Color(0xFFF0FAFF), Color(0xFFF3FCEB),
  ];
  final Color heroText = const Color(0xFF28105F);
  final Color heroSubtitle = const Color(0xFF574B78);
  final Color heroButton = const Color(0xFF8128D5);
  final Color heroButtonText = Colors.white;
  final Color heroGlow = const Color(0x99FFFFFF);
  final Color avatarSurface = const Color(0xFFFFE9A8);
  final Color selectedChip = const Color(0xFF8128D5);
  final Color selectedChipText = Colors.white;
  final Color cardBorder = const Color(0xFFD4EAF7);
  final Color progressSurface = const Color(0xE6F1F8FF);
  final Color progressTrack = const Color(0xFFD7EAF4);
  final Color progressFill = const Color(0xFFFFC928);
  final Color navSurface = const Color(0xFFF9FDFF);
  final Color navHighlight = const Color(0xFFFFFFFF);
  final Color navBorder = const Color(0xFFD9ECF8);
  final Color navSelectedSurface = const Color(0xFFFFFFFF);
  final Color navSelectedBorder = const Color(0xFFE5D7FA);
  final Color navShadowColor = const Color(0x66315D91);
  final List<BoxShadow> navSelectedShadow = const [BoxShadow(color: Color(0x443D2B75), blurRadius: 12, offset: Offset(0, 5))];
  final Color selectedNav = const Color(0xFF8128D5);
  final List<Color> activityColors = const [Color(0xFFE8F5FF), Color(0xFFEAF8E9), Color(0xFFF4E9FF)];
  final List<BoxShadow> cardShadow = const [BoxShadow(color: Color(0x33398DC5), blurRadius: 18, offset: Offset(0, 7))];
  final List<BoxShadow> navShadow = const [BoxShadow(color: Color(0x1F398DC5), blurRadius: 12, offset: Offset(0, -3))];
}

class CommonColors {
  const CommonColors();
  final Color white = Colors.white;
  final Color transparent = Colors.transparent;
}