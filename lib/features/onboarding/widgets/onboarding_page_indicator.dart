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

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(pageCount, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive
              ? dimensions.activeDotWidth
              : dimensions.inactiveDotWidth,
          height: dimensions.dotHeight,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.onboarding.activeDot
                : AppColors.onboarding.inactiveDot,
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }
}