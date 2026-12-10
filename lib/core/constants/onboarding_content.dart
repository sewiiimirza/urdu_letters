import 'asset_paths.dart';

class OnboardingPageData {
  const OnboardingPageData({
    required this.title,
    required this.description,
    required this.image,
  });

  final String title;
  final String description;
  final String image;
}

abstract final class OnboardingContent {
  static const List<OnboardingPageData> pages = [
    OnboardingPageData(
      title: 'Learn Letters',
      description: 'Discover Urdu letters with colorful pictures and fun lessons.',
      image: AssetPaths.onboardingLearnLetters,
    ),
    OnboardingPageData(
      title: 'Listen & Pronounce',
      description: 'Listen to every letter and learn how to pronounce it.',
      image: AssetPaths.onboardingRewards,
    ),
    OnboardingPageData(
      title: 'Play & Practice',
      description: 'Practice what you learn with fun activities and games.',
      image: AssetPaths.onboardingPractice,
    ),
  ];

  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String getStarted = 'Get Started';
}