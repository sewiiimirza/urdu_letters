import 'asset_paths.dart';
import 'app_strings.dart';

class OnboardingPageData {
  const OnboardingPageData({
    required this.title,
    required this.urduTitle,
    required this.description,
    required this.image,
  });

  final String title;
  final String urduTitle;
  final String description;
  final String image;
}

abstract final class OnboardingContent {
  static const List<OnboardingPageData> pages = [
    OnboardingPageData(
      title: AppStrings.learnLetters,
      urduTitle: AppStrings.learnLettersUrdu,
      description: AppStrings.learnLettersDescription,
      image: AssetPaths.onboardingLearnLetters,
    ),
    OnboardingPageData(
      title: AppStrings.listenPronounce,
      urduTitle: AppStrings.listenPronounceUrdu,
      description: AppStrings.listenPronounceDescription,
      image: AssetPaths.onboardingRewards,
    ),
    OnboardingPageData(
      title: AppStrings.playPractice,
      urduTitle: AppStrings.playPracticeUrdu,
      description: AppStrings.playPracticeDescription,
      image: AssetPaths.onboardingPractice,
    ),
  ];

  static const String skip = AppStrings.skip;
  static const String next = AppStrings.next;
  static const String getStarted = AppStrings.getStarted;
}