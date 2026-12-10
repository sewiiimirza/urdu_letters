import 'package:flutter/material.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/onboarding_content.dart';
import '../../../core/widgets/app_button.dart';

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
      padding: EdgeInsets.symmetric(horizontal: dimensions.horizontalPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            label: isLastPage
                ? OnboardingContent.getStarted
                : OnboardingContent.next,
            onPressed: onNext,
          ),
          if (!isLastPage)
            AppButton(
              label: OnboardingContent.skip,
              onPressed: onSkip,
              textOnly: true,
            ),
        ],
      ),
    );
  }
}