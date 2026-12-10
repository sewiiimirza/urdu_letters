import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/app_text.dart';
import '../models/lesson_item.dart';

class LessonCard extends StatelessWidget {
  const LessonCard({required this.lesson, required this.onTap});
  final LessonItem lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    final cardColor = AppColors.home.lessonCardColors[lesson.colorIndex];
    final highlight = AppColors.home.lessonCardHighlights[lesson.colorIndex];
    return Material(
      color: cardColor,
      elevation: d.lessonCardElevation,
      shadowColor: AppColors.home.cardShadowColor,
      surfaceTintColor: AppColors.common.transparent,
      borderRadius: BorderRadius.circular(d.cardRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [highlight, cardColor],
            ),
            borderRadius: BorderRadius.circular(d.cardRadius),
            border: Border.all(color: AppColors.home.cardHighlightBorder, width: 1.2),
          ),
          child: Stack(
            children: [
              Positioned(
                top: d.smallGap,
                right: d.smallGap,
                child: Container(
                  width: d.lessonIllustrationSize + d.itemGap,
                  height: d.lessonIllustrationSize + d.itemGap,
                  decoration: BoxDecoration(
                    color: AppColors.home.iconBubble,
                    shape: BoxShape.circle,
                    boxShadow: AppColors.home.iconBubbleShadow,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(d.cardPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: AppIcon(assetPath: lesson.illustration, size: d.lessonIllustrationSize),
                    ),
                    const Spacer(),
                    AppText(lesson.urdu, variant: AppTextVariant.urduHeading,
                        textDirection: TextDirection.rtl),
                    AppText(lesson.title, variant: AppTextVariant.heading),
                    AppText(lesson.description),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
