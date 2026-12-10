import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/asset_paths.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/app_text.dart';
import '../../core/services/urdu_tts_service.dart';
import '../navigation/navigation_screen.dart';
import 'models/lesson_item.dart';
import 'widgets/activity_tile.dart';
import 'widgets/home_header.dart';
import 'widgets/home_section_title.dart';
import 'widgets/home_welcome_card.dart';
import 'widgets/learning_type_tabs.dart';
import 'widgets/lesson_card.dart';
import 'widgets/progress_card.dart';

// Home screen: compose reusable home widgets and delegate lesson speech to the TTS service.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navigationIndex = 0;
  int _learningTypeIndex = 0;

  static const _learningTypes = AppStrings.learningCategories;
  static const List<List<LessonItem>> _lessons = [
    [
      LessonItem(AppStrings.alif, AppStrings.alifUrdu, AppStrings.recognizeAlif, AssetPaths.alifCard, 0),
      LessonItem(AppStrings.bay, AppStrings.bayUrdu, AppStrings.practiceBay, AssetPaths.bayCard, 1),
      LessonItem(AppStrings.pay, AppStrings.payUrdu, AppStrings.recognizePay, AssetPaths.payCard, 2),
      LessonItem(AppStrings.tay, AppStrings.tayUrdu, AppStrings.exploreTay, AssetPaths.tayCard, 3),
    ],
    [
      LessonItem(AppStrings.zabar, AppStrings.zabarUrdu, AppStrings.shortASound, AssetPaths.volume, 0),
      LessonItem(AppStrings.zer, AppStrings.zerUrdu, AppStrings.shortISound, AssetPaths.microphone, 1),
      LessonItem(AppStrings.pesh, AppStrings.peshUrdu, AppStrings.shortUSound, AssetPaths.play, 2),
    ],
    [
      LessonItem(AppStrings.joinLetters, AppStrings.joinedLettersUrdu, AppStrings.blendLetters, AssetPaths.stackedBooks, 2),
      LessonItem(AppStrings.buildAWord, AppStrings.joinedWordUrdu, AppStrings.readJoinedWord, AssetPaths.childrenReadingTogether, 3),
    ],
    [
      LessonItem(AppStrings.anaar, AppStrings.anaarUrdu, AppStrings.readWithPicture, AssetPaths.pomegranate, 0),
      LessonItem(AppStrings.aam, AppStrings.aamUrdu, AppStrings.listenReadRepeat, AssetPaths.mango, 1),
      LessonItem(AppStrings.kitaab, AppStrings.kitaabUrdu, AppStrings.breakWordIntoLetters, AssetPaths.stackedBooks, 2),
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
                        title: AppStrings.letsLearn,
                        subtitle: AppStrings.chooseLearningPath,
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
                        title: AppStrings.funActivities,
                        subtitle: AppStrings.practiceThroughPlay,
                      ),
                      SizedBox(height: dimensions.itemGap),
                      ActivityTile(
                        title: AppStrings.listenPronounceActivity,
                        subtitle: AppStrings.listenPronounceHint,
                        assetPath: AssetPaths.microphone,
                        tint: AppColors.home.activityColors[0],
                        onTap: () => setState(() => _learningTypeIndex = 0),
                      ),
                      ActivityTile(
                        title: AppStrings.writingPractice,
                        subtitle: AppStrings.writingPracticeHint,
                        assetPath: AssetPaths.stackedBooks,
                        tint: AppColors.home.activityColors[1],
                        onTap: _showNotice,
                      ),
                      ActivityTile(
                        title: AppStrings.learningGames,
                        subtitle: AppStrings.learningGamesHint,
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
                    onPressed: () => _speakLesson(lesson.urdu),
                    icon: const Icon(Icons.volume_up_rounded),
                    label: const Text(AppStrings.listen),
                  ),
                ),
                SizedBox(width: AppDimensions.home.itemGap),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text(AppStrings.startLesson),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _speakLesson(String text) async {
    final played = await UrduTtsService.instance.speak(text);
    if (!mounted || played) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.urduVoiceUnavailable)),
    );
  }

  void _showNotice() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppStrings.writingPracticeComingSoon)),
    );
  }
}
