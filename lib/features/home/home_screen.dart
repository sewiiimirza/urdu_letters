import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/asset_paths.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/app_text.dart';
import '../navigation/navigation_screen.dart';
import 'models/lesson_item.dart';
import 'widgets/activity_tile.dart';
import 'widgets/home_header.dart';
import 'widgets/home_section_title.dart';
import 'widgets/home_welcome_card.dart';
import 'widgets/learning_type_tabs.dart';
import 'widgets/lesson_card.dart';
import 'widgets/progress_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navigationIndex = 0;
  int _learningTypeIndex = 0;

  static const _learningTypes = ['Huroof', 'Harakat', 'Jor Tor', 'Alfaaz'];
  static const List<List<LessonItem>> _lessons = [
    [
      LessonItem('Alif', 'ا', 'Recognize Alif and learn its sound', AssetPaths.alifCard, 0),
      LessonItem('Bay', 'ب', 'Listen and practice Bay', AssetPaths.bayCard, 1),
      LessonItem('Pay', 'پ', 'Recognize and pronounce Pay', AssetPaths.payCard, 2),
      LessonItem('Tay', 'ت', 'Explore the letter Tay', AssetPaths.tayCard, 3),
    ],
    [
      LessonItem('Zabar', 'َ', 'Learn the short “a” sound', AssetPaths.volume, 0),
      LessonItem('Zer', 'ِ', 'Learn the short “i” sound', AssetPaths.microphone, 1),
      LessonItem('Pesh', 'ُ', 'Learn the short “u” sound', AssetPaths.play, 2),
    ],
    [
      LessonItem('Join letters', 'اب', 'Blend two letters together', AssetPaths.stackedBooks, 2),
      LessonItem('Build a word', 'بابا', 'Read a word by joining sounds', AssetPaths.childrenReadingTogether, 3),
    ],
    [
      LessonItem('Anaar', 'انار', 'Read the word with its picture', AssetPaths.pomegranate, 0),
      LessonItem('Aam', 'آم', 'Listen, read and repeat', AssetPaths.mango, 1),
      LessonItem('Kitaab', 'کتاب', 'Break a word into letters', AssetPaths.stackedBooks, 2),
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.home;
    return Scaffold(
      backgroundColor: AppColors.common.transparent,
      body: SafeArea(
        bottom: false,
        child: AppBackground(
          showGardenDecorations: true,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    dimensions.pagePadding,
                    dimensions.topPadding,
                    dimensions.pagePadding,
                    dimensions.contentBottomPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HomeHeader(),
                      SizedBox(height: dimensions.sectionGap),
                      HomeWelcomeCard(
                        onContinue: () => setState(() => _navigationIndex = 1),
                      ),
                      SizedBox(height: dimensions.sectionGap),
                      const HomeSectionTitle(
                        title: 'Let’s Learn!',
                        subtitle: 'Choose your learning path',
                      ),
                      SizedBox(height: dimensions.itemGap),
                      LearningTypeTabs(
                        items: _learningTypes,
                        selectedIndex: _learningTypeIndex,
                        onSelected: (index) => setState(() => _learningTypeIndex = index),
                      ),
                      SizedBox(height: dimensions.itemGap),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _lessons[_learningTypeIndex].length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: dimensions.itemGap,
                          mainAxisSpacing: dimensions.itemGap,
                          mainAxisExtent: dimensions.lessonCardHeight,
                        ),
                        itemBuilder: (context, index) {
                          final lesson = _lessons[_learningTypeIndex][index];
                          return LessonCard(
                            lesson: lesson,
                            onTap: () => _openLesson(lesson),
                          );
                        },
                      ),
                      SizedBox(height: dimensions.sectionGap),
                      const HomeSectionTitle(
                        title: 'Fun Activities',
                        subtitle: 'Practice through play',
                      ),
                      SizedBox(height: dimensions.itemGap),
                      ActivityTile(
                        title: 'Listen & Pronounce',
                        subtitle: 'Tap a letter or word to hear it',
                        assetPath: AssetPaths.microphone,
                        tint: AppColors.home.activityColors[0],
                        onTap: () => setState(() => _learningTypeIndex = 0),
                      ),
                      ActivityTile(
                        title: 'Writing Practice',
                        subtitle: 'Trace letters with your finger',
                        assetPath: AssetPaths.stackedBooks,
                        tint: AppColors.home.activityColors[1],
                        onTap: () => _showNotice('Writing Practice'),
                      ),
                      ActivityTile(
                        title: 'Learning Games & Quiz',
                        subtitle: 'Match, arrange and test your skills',
                        assetPath: AssetPaths.navGames,
                        tint: AppColors.home.activityColors[2],
                        onTap: () => setState(() => _navigationIndex = 2),
                      ),
                      SizedBox(height: dimensions.sectionGap),
                      ProgressCard(onTap: () => setState(() => _navigationIndex = 3)),
                    ],
                  ),
                ),
              ),
              NavigationScreen(
                selectedIndex: _navigationIndex,
                onSelected: (index) => setState(() => _navigationIndex = index),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openLesson(LessonItem lesson) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.home.cardSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.home.sheetRadius),
        ),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.home.pagePadding,
          AppDimensions.home.sheetTopPadding,
          AppDimensions.home.pagePadding,
          AppDimensions.home.sheetBottomPadding,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(lesson.title, variant: AppTextVariant.heading),
            SizedBox(height: AppDimensions.home.sectionGap),
            AppText(
              lesson.urdu,
              variant: AppTextVariant.urduHeading,
              textDirection: TextDirection.rtl,
            ),
            SizedBox(height: AppDimensions.home.itemGap),
            AppText(lesson.description, textAlign: TextAlign.center),
            SizedBox(height: AppDimensions.home.sectionGap),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Pronunciation audio will be connected in the audio lesson step.'),
                      ),
                    ),
                    icon: const Icon(Icons.volume_up_rounded),
                    label: const Text('Listen'),
                  ),
                ),
                SizedBox(width: AppDimensions.home.itemGap),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start lesson'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showNotice(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature screen is planned as the next learning flow.')),
    );
  }
}
