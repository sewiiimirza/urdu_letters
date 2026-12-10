import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/onboarding_content.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({
    super.key,
    required this.pageController,
    required this.onPageChanged,
  });

  final PageController pageController;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.onboarding;
    final colors = AppColors.onboarding;

    return PageView.builder(
      controller: pageController,
      itemCount: OnboardingContent.pages.length,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        final page = OnboardingContent.pages[index];
        return Stack(
          children: [
            Positioned(
              top: dimensions.illustrationTopInset,
              left: dimensions.illustrationSideInset,
              right: dimensions.illustrationSideInset,
              height: MediaQuery.sizeOf(context).height * dimensions.illustrationScreenFactor,
              child: Image.asset(
                page.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
            ),
            Positioned(
              left: dimensions.horizontalPadding,
              right: dimensions.horizontalPadding,
              bottom: dimensions.cardTextBottomInset,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    page.urduTitle,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: colors.title,
                      fontSize: dimensions.urduTitleFontSize,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: dimensions.urduTitleEnglishGap),
                  Text(
                    page.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.title,
                      fontSize: dimensions.titleFontSize,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: dimensions.titleDescriptionGap),
                  Text(
                    page.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.description,
                      fontSize: dimensions.descriptionFontSize,
                      height: dimensions.descriptionLineHeight,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}