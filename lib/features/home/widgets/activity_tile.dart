import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/app_text.dart';

class ActivityTile extends StatelessWidget {
  const ActivityTile({
    required this.title,
    required this.subtitle,
    required this.assetPath,
    required this.tint,
    required this.onTap,
  });
  final String title;
  final String subtitle;
  final String assetPath;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Padding(
      padding: EdgeInsets.only(bottom: d.itemGap),
      child: Material(
        elevation: d.activityElevation,
        shadowColor: AppColors.home.cardShadowColor,
        borderRadius: BorderRadius.circular(d.cardRadius),
        child: AppCard(
        color: tint,
        borderRadius: BorderRadius.circular(d.cardRadius),
        boxShadow: AppColors.home.cardShadow,
        child: ListTile(
          onTap: onTap,
          leading: AppIcon(assetPath: assetPath, size: d.activityIconSize),
          title: AppText(title, variant: AppTextVariant.heading),
          subtitle: AppText(subtitle),
          trailing: Icon(Icons.chevron_right_rounded, color: AppColors.home.icon),
        ),
        ),
      ),
    );
  }
}
