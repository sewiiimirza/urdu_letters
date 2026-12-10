/// Centralized layout dimensions. Keep feature-specific values grouped.
abstract final class AppDimensions {
  AppDimensions._();

  static const splash = SplashDimensions();
  static const onboarding = OnboardingDimensions();
}

class SplashDimensions {
  const SplashDimensions();

  final double brandingTopFactor = 0.025;
  final double illustrationTopFactor = 0.29;
  final double illustrationBottomFactor = 0.105;
  final double bottomInset = 8;
  final double horizontalInset = 18;
  final double logoWidth = 238;
  final double logoHeight = 150;
  final double taglineFontSize = 15;
  final double loadingWidth = 150;
  final double loadingHeight = 10;
}

class OnboardingDimensions {
  const OnboardingDimensions();

  final double horizontalPadding = 28;
  final double illustrationHeightFactor = 0.43;
  final double titleFontSize = 27;
  final double descriptionFontSize = 16;
  final double buttonHeight = 54;
  final double buttonRadius = 28;
  final double dotHeight = 9;
  final double activeDotWidth = 25;
  final double inactiveDotWidth = 9;
}