import 'package:flutter/material.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/onboarding_content.dart';
import '../../../core/widgets/app_text.dart';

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
              height: MediaQuery.sizeOf(context).height *
                  dimensions.illustrationScreenFactor,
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
                  AppText(
                    page.urduTitle,
                    variant: AppTextVariant.urduHeading,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                  ),
                  SizedBox(height: dimensions.urduTitleEnglishGap),
                  AppText(
                    page.title,
                    variant: AppTextVariant.heading,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: dimensions.titleDescriptionGap),
                  AppText(
                    page.description,
                    variant: AppTextVariant.body,
                    textAlign: TextAlign.center,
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