/// Shared, named dimensions for feature layouts.
abstract final class AppDimensions {
  AppDimensions._();
  static const splash = SplashDimensions();
  static const onboarding = OnboardingDimensions();
}

class SplashDimensions {
  const SplashDimensions();
  final double logoWidth = 238;
  final double logoHeight = 150;
  final double horizontalInset = 18;
  final double bottomInset = 8;
  final double taglineFontSize = 15;
  final double progressWidth = 150;
  final double progressHeight = 10;
}

class OnboardingDimensions {
  const OnboardingDimensions();
  final double horizontalPadding = 28;
  final double titleFontSize = 27;
  final double descriptionFontSize = 16;
  final double buttonHeight = 54;
  final double buttonRadius = 28;
  final double indicatorHeight = 9;
  final double activeIndicatorWidth = 25;
  final double inactiveIndicatorWidth = 9;
}