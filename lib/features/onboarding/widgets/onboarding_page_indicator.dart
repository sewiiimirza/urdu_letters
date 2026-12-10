import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    super.key,
    required this.currentPage,
    required this.pageCount,
  });

  final int currentPage;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.onboarding;
    final colors = AppColors.onboarding;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(pageCount, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: dimensions.indicatorAnimationDuration,
          margin: EdgeInsets.symmetric(
            horizontal: dimensions.indicatorDotSpacing,
          ),
          width: isActive
              ? dimensions.activeDotWidth
              : dimensions.inactiveDotWidth,
          height: dimensions.dotHeight,
          decoration: BoxDecoration(
            color: isActive
                ? colors.activeIndicator
                : colors.inactiveIndicator,
            borderRadius: BorderRadius.circular(dimensions.indicatorRadius),
          ),
        );
      }),
    );
  }
}