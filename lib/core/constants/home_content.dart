import 'app_strings.dart';
import 'asset_paths.dart';
import '../../features/home/models/lesson_item.dart';

/// Home screen content model. Keep category and lesson data out of screen widgets.
abstract final class HomeContent {
  HomeContent._();

  static const learningCategories = AppStrings.learningCategories;

  static const List<List<LessonItem>> lessonsByCategory = [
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
}
