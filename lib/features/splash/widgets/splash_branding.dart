import 'package:flutter/material.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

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
          errorBuilder: (_, __, ___) => Text(
            'Little Learners',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: dimensions.logoFallbackFontSize,
              height: dimensions.logoFallbackLineHeight,
              fontWeight: FontWeight.w900,
              color: colors.navy,
            ),
          ),
        ),
        SizedBox(height: dimensions.brandingGap),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: dimensions.qaidaHorizontalPadding,
            vertical: dimensions.qaidaVerticalPadding,
          ),
          decoration: BoxDecoration(
            color: colors.qaidaBadge,
            borderRadius: BorderRadius.circular(dimensions.qaidaRadius),
            boxShadow: [
              BoxShadow(
                color: colors.logoShadow,
                blurRadius: dimensions.logoShadowBlur,
                offset: Offset(0, dimensions.logoShadowOffset),
              ),
            ],
          ),
          child: Text(
            'حروف تہجی',
            style: TextStyle(
              color: colors.navy,
              fontSize: dimensions.qaidaFontSize,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}