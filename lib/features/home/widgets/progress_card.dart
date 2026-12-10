import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Material(
      elevation: d.activityElevation,
      shadowColor: AppColors.home.cardShadowColor,
      borderRadius: BorderRadius.circular(d.cardRadius),
      child: AppCard(
      color: AppColors.home.progressSurface,
      borderRadius: BorderRadius.circular(d.cardRadius),
      boxShadow: AppColors.home.cardShadow,
      padding: EdgeInsets.all(d.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(child: AppText(AppStrings.myProgress, variant: AppTextVariant.heading)),
              TextButton(onPressed: onTap, child: const Text(AppStrings.viewAll)),
            ],
          ),
          const AppText(AppStrings.lettersLearned),
          SizedBox(height: d.smallGap),
          ClipRRect(
            borderRadius: BorderRadius.circular(d.progressRadius),
            child: LinearProgressIndicator(
              value: 12 / 39,
              minHeight: d.progressHeight,
              backgroundColor: AppColors.home.progressTrack,
              color: AppColors.home.progressFill,
            ),
          ),
        ],
      ),
      ),
    );
  }
}
