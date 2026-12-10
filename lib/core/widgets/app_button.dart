import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import 'app_text.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.expand = true,
    this.textOnly = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool expand;
  final bool textOnly;

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.onboarding;
    if (textOnly) {
      return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: AppColors.onboarding.skipText,
          padding: EdgeInsets.symmetric(vertical: dimensions.skipVerticalPadding),
        ),
        child: AppText(label, variant: AppTextVariant.button),
      );
    }

    final button = SizedBox(
      height: dimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.onboarding.button,
          foregroundColor: AppColors.onboarding.buttonText,
          elevation: dimensions.buttonElevation,
          padding: EdgeInsets.symmetric(vertical: dimensions.buttonLabelVerticalPadding),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(dimensions.buttonRadius),
          ),
        ),
        child: AppText(label, variant: AppTextVariant.button),
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}