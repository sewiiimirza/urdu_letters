/// Centralized dimensions for all feature screens and widgets.
abstract final class AppDimensions {
  AppDimensions._();
  static const splash = SplashDimensions();
  static const onboarding = OnboardingDimensions();
  static const background = BackgroundDimensions();
  static const home = HomeDimensions();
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
  final double logoFallbackFontSize = 48;
  final double logoFallbackLineHeight = 0.98;
  final double brandingPillSpacing = 2;
  final double brandingPillHorizontalPadding = 25;
  final double brandingPillVerticalPadding = 8;
  final double brandingPillRadius = 24;
  final double brandingShadowBlur = 7;
  final double brandingShadowOffset = 3;
  final double urduTitleFontSize = 23;
  final double taglineFontSize = 15;
  final double taglineLineHeight = 1.15;
  final double taglineLoadingSpacing = 9;
  final double loadingWidth = 150;
  final double loadingHeight = 10;
  final double loadingRadius = 20;
  final double loadingLabelSpacing = 7;
  final double loadingLabelFontSize = 12;
  final Duration loadingDuration = Duration(milliseconds: 4200);
}

class OnboardingDimensions {
  const OnboardingDimensions();
  final double horizontalPadding = 28;
  final double illustrationHeightFactor = 0.43;
  final double illustrationTopInset = 12;
  final double illustrationSideInset = 20;
  final double illustrationScreenFactor = 0.48;
  final double cardTextBottomInset = 165;
  final double urduTitleFontSize = 23;
  final double urduTitleEnglishGap = 3;
  final double titleFontSize = 27;
  final double descriptionFontSize = 16;
  final double descriptionLineHeight = 1.45;
  final double titleDescriptionGap = 10;
  final double illustrationTitleGap = 14;
  final double cardTopRadius = 42;
  final double cardShadowBlur = 16;
  final double cardShadowOffsetY = -3;
  final double foregroundGardenLeftWidth = 104;
  final double foregroundGardenRightWidth = 116;
  final double foregroundGardenHeight = 94;
  final double cardSideInset = 12;
  final double cardHeightFactor = 0.53;
  final double pageContentBottomInset = 145;
  final double buttonHeight = 54;
  final double buttonRadius = 28;
  final double buttonElevation = 4;
  final double dotHeight = 9;
  final double activeDotWidth = 25;
  final double inactiveDotWidth = 9;
  final double indicatorDotSpacing = 4;
  final double indicatorRadius = 20;
  final double pageIndicatorGap = 18;
  final double buttonFontSize = 16;
  final double buttonLabelVerticalPadding = 12;
  final double skipVerticalPadding = 6;
  final double controlsHorizontalPadding = 28;
  final double controlsBottomPadding = 8;
  final Duration pageTransitionDuration = Duration(milliseconds: 320);
  final Duration indicatorAnimationDuration = Duration(milliseconds: 220);
}

class BackgroundDimensions {
  const BackgroundDimensions();
  final double topCloudsTop = 18;
  final double topCloudsLeft = -18;
  final double topCloudsWidth = 190;
  final double topCloudsHeight = 92;
  final double topTreeTop = 145;
  final double topTreeRight = -34;
  final double topTreeSize = 112;
  final double cloudOneTop = 42;
  final double cloudOneLeft = -28;
  final double cloudOneWidth = 116;
  final double cloudOneHeight = 42;
  final double cloudTwoTop = 88;
  final double cloudTwoRight = -22;
  final double cloudTwoWidth = 104;
  final double cloudTwoHeight = 38;
  final double cloudThreeTop = 160;
  final double cloudThreeLeft = -42;
  final double cloudThreeWidth = 110;
  final double cloudThreeHeight = 38;
  final double cloudRadius = 40;
  final double cloudShadowBlur = 12;
  final double cloudShadowOffset = 5;
  final double gardenTreeLeft = -28;
  final double gardenTreeBottom = 2;
  final double gardenTreeSize = 178;
  final double gardenBushLeft = 0;
  final double gardenBushBottom = 0;
  final double gardenBushWidth = 142;
  final double gardenBushHeight = 116;
  final double gardenPatchRight = -4;
  final double gardenPatchBottom = 0;
  final double gardenPatchWidth = 158;
  final double gardenPatchHeight = 120;
  final double gardenHillHeight = 66;
}

class HomeDimensions {
  const HomeDimensions();
  final double pagePadding = 18;
  final double topPadding = 12;
  final double contentBottomPadding = 22;
  final double sectionGap = 22;
  final double itemGap = 10;
  final double smallGap = 5;
  final double cardPadding = 14;
  final double cardRadius = 24;
  final double bannerRadius = 30;
  final double avatarRadius = 25;
  final double avatarIconSize = 42;
  final double settingsButtonSize = 44;
  final double settingsIconSize = 23;
  final double lessonIllustrationSize = 76;
  final double lessonCardElevation = 8;
  final double heroGardenHeight = 36;
  final double heroCharacterSize = 138;
  final double heroFlowerSize = 54;
  final double navAssetSize = 32;
  final double navSelectedAssetSize = 38;
  final double heroIllustrationSize = 116;
  final double buttonHeight = 42;
  final double lessonCardHeight = 158;
  final double lessonEmojiSize = 30;
  final double activityIconSize = 32;
  final double progressRadius = 20;
  final double progressHeight = 9;
  final double navRadius = 26;
  final double navTopPadding = 10;
  final double navBottomPadding = 24;
  final double navItemPadding = 9;
  final double navIconSize = 23;
  final double sheetRadius = 30;
  final double sheetTopPadding = 28;
  final double sheetBottomPadding = 30;
}
