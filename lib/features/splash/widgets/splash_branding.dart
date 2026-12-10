import 'package:flutter/material.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_text.dart';

class SplashBranding extends StatelessWidget {
  const SplashBranding({super.key});

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.splash;
    final colors = AppColors.splash;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          AssetPaths.logo,
          width: dimensions.logoWidth,
          height: dimensions.logoHeight,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const AppText(
            'Little Learners',
            variant: AppTextVariant.logoFallback,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: dimensions.brandingPillSpacing),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: dimensions.brandingPillHorizontalPadding,
            vertical: dimensions.brandingPillVerticalPadding,
          ),
          decoration: BoxDecoration(
            color: colors.brandingPill,
            borderRadius: BorderRadius.circular(dimensions.brandingPillRadius),
            boxShadow: [
              BoxShadow(
                color: colors.shadow,
                blurRadius: dimensions.brandingShadowBlur,
                offset: Offset(0, dimensions.brandingShadowOffset),
              ),
            ],
          ),
          child: const AppText(
            'حروف تہجی',
            variant: AppTextVariant.urduHeading,
          ),
        ),
      ],
    );
  }
}