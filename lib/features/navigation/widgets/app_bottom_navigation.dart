import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/app_text.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({required this.selectedIndex, required this.onSelected});
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    (label: AppStrings.navHome, asset: AssetPaths.navHome),
    (label: AppStrings.navLearn, asset: AssetPaths.navLearn),
    (label: AppStrings.navGames, asset: AssetPaths.navGames),
    (label: AppStrings.navProgress, asset: AssetPaths.navProfile),
  ];

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Padding(
      padding: EdgeInsets.fromLTRB(d.navOuterMargin, 0, d.navOuterMargin, d.navBottomMargin),
      child: Material(
        color: AppColors.home.navSurface,
        elevation: d.navElevation,
        shadowColor: AppColors.home.navShadowColor,
        borderRadius: BorderRadius.circular(d.navRadius),
        child: Container(
          padding: EdgeInsets.fromLTRB(d.navHorizontalPadding, d.navTopPadding,
              d.navHorizontalPadding, d.navInnerBottomPadding),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(d.navRadius),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.home.navHighlight, AppColors.home.navSurface],
            ),
            border: Border.all(color: AppColors.home.navBorder),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (index) {
              final item = _items[index];
              final selected = index == selectedIndex;
              return Expanded(
                child: InkWell(
                  onTap: () => onSelected(index),
                  borderRadius: BorderRadius.circular(d.navItemRadius),
                  child: AnimatedContainer(
                    duration: d.navAnimationDuration,
                    curve: Curves.easeOutBack,
                    padding: EdgeInsets.symmetric(vertical: d.navItemVerticalPadding),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.home.navSelectedSurface : AppColors.common.transparent,
                      borderRadius: BorderRadius.circular(d.navItemRadius),
                      boxShadow: selected ? AppColors.home.navSelectedShadow : null,
                      border: selected ? Border.all(color: AppColors.home.navSelectedBorder) : null,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(
                          assetPath: item.asset,
                          size: selected ? d.navSelectedAssetSize : d.navAssetSize,
                        ),
                        SizedBox(height: d.navLabelGap),
                        AppText(
                          item.label,
                          variant: AppTextVariant.caption,
                          style: TextStyle(
                            color: selected ? AppColors.home.selectedNav : AppColors.home.mutedText,
                            fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
