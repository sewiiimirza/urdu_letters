import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/app_text.dart';

// Home screen: greeting, learner avatar and settings action.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Row(
      children: [
        CircleAvatar(
          radius: d.avatarRadius,
          backgroundColor: AppColors.home.avatarSurface,
          child: AppIcon(assetPath: AssetPaths.boyReading, size: d.avatarIconSize),
        ),
        SizedBox(width: d.itemGap),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(AppStrings.greeting, variant: AppTextVariant.heading),
              AppText(AppStrings.greetingSubtitle),
            ],
          ),
        ),
        Material(
          color: AppColors.home.settingsSurface,
          shape: const CircleBorder(),
          elevation: d.lessonCardElevation / 2,
          shadowColor: AppColors.home.settingsShadow,
          child: SizedBox(
            width: d.settingsButtonSize,
            height: d.settingsButtonSize,
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.settings_rounded,
                color: AppColors.home.icon,
                size: d.settingsIconSize,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
