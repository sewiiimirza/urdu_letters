import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/app_text.dart';

// Home screen: introductory learning banner.
class HomeWelcomeCard extends StatelessWidget {
  const HomeWelcomeCard({super.key, required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Material(
      color: AppColors.home.bannerSurface,
      elevation: d.heroElevation,
      shadowColor: AppColors.home.cardShadowColor,
      borderRadius: BorderRadius.circular(d.bannerRadius),
      child: AppCard(
        color: AppColors.home.bannerSurface,
        borderRadius: BorderRadius.circular(d.bannerRadius),
        boxShadow: AppColors.home.cardShadow,
        padding: EdgeInsets.all(d.cardPadding),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: -d.cardPadding,
              bottom: -d.cardPadding,
              child: AppIcon(
                assetPath: AssetPaths.flowerBush,
                size: d.heroGardenHeight * 2.8,
              ),
            ),
            Positioned(
              right: -d.cardPadding,
              bottom: -d.cardPadding,
              child: AppIcon(
                assetPath: AssetPaths.flowerPatch,
                size: d.heroGardenHeight * 2.5,
              ),
            ),
            Positioned(
              right: d.heroGardenHeight,
              top: -d.cardPadding,
              child: AppIcon(
                assetPath: AssetPaths.butterfly,
                size: d.heroFlowerSize * 0.55,
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        AppStrings.appName,
                        variant: AppTextVariant.heading,
                        style: AppTypography.homeHeroTitle,
                      ),
                      SizedBox(height: d.smallGap),
                      AppText(
                        AppStrings.heroTagline,
                        style: AppTypography.homeHeroSubtitle,
                      ),
                      SizedBox(height: d.itemGap),
                      SizedBox(
                        height: d.buttonHeight,
                        child: FilledButton(
                          onPressed: onContinue,
                          child: const Text(AppStrings.continueLearning),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: d.itemGap),
                AppIcon(
                  assetPath: AssetPaths.childrenReadingTogether,
                  size: d.heroCharacterSize,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
