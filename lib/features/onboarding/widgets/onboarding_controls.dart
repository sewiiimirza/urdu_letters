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
    final colors = AppColors.onboarding;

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
                backgroundColor: colors.button,
                foregroundColor: colors.buttonText,
                elevation: dimensions.buttonElevation,
                padding: EdgeInsets.symmetric(
                  vertical: dimensions.buttonLabelVerticalPadding,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(dimensions.buttonRadius),
                ),
              ),
              child: Text(
                isLastPage
                    ? OnboardingContent.getStarted
                    : OnboardingContent.next,
                style: TextStyle(
                  fontSize: dimensions.buttonFontSize,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          if (!isLastPage)
            TextButton(
              onPressed: onSkip,
              style: TextButton.styleFrom(
                foregroundColor: colors.skipText,
                padding: EdgeInsets.symmetric(
                  vertical: dimensions.skipVerticalPadding,
                ),
              ),
              child: const Text(
                OnboardingContent.skip,
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
        ],
      ),
    );
  }
}