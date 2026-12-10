import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/onboarding_content.dart';

class OnboardingControls extends StatelessWidget {
  const OnboardingControls({
    super.key,
    required this.isLastPage,
    required this.onSkip,
    required this.onNext,
  });

  final bool isLastPage;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.onboarding;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: dimensions.horizontalPadding,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: dimensions.buttonHeight,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.onboarding.primaryButton,
                foregroundColor: AppColors.onboarding.primaryButtonText,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(dimensions.buttonRadius),
                ),
              ),
              child: Text(
                isLastPage
                    ? OnboardingContent.getStarted
                    : OnboardingContent.next,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
          TextButton(
            onPressed: onSkip,
            child: const Text(
              OnboardingContent.skip,
              style: TextStyle(
                color: AppColors.onboarding.skipText,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}