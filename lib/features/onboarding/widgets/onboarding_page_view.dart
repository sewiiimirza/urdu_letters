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

    return PageView.builder(
      controller: pageController,
      itemCount: OnboardingContent.pages.length,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        final page = OnboardingContent.pages[index];
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: dimensions.horizontalPadding,
          ),
          child: Column(
            children: [
              Expanded(
                flex: 6,
                child: FractionallySizedBox(
                  heightFactor: dimensions.illustrationHeightFactor,
                  child: Image.asset(
                    page.image,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                page.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.onboarding.title,
                  fontSize: dimensions.titleFontSize,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                page.description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.onboarding.description,
                  fontSize: dimensions.descriptionFontSize,
                  height: 1.45,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(flex: 2),
            ],
          ),
        );
      },
    );
  }
}