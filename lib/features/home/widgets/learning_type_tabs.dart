import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class LearningLearningTypeTabs extends StatelessWidget {
  const LearningTypeTabs({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(items.length, (index) {
          final selected = index == selectedIndex;
          return Padding(
            padding: EdgeInsets.only(right: d.itemGap),
            child: ChoiceChip(
              label: Text(items[index]),
              selected: selected,
              onSelected: (_) => onSelected(index),
              selectedColor: AppColors.home.selectedChip,
              backgroundColor: AppColors.home.cardSurface,
              labelStyle: TextStyle(
                color: selected ? AppColors.home.selectedChipText : AppColors.home.text,
                fontWeight: FontWeight.w800,
              ),
              side: BorderSide(color: AppColors.home.cardBorder),
            ),
          );
        }),
      ),
    );
  }
}
