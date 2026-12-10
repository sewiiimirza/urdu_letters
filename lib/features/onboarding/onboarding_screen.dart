import 'package:flutter/material.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/onboarding_content.dart';
import '../../core/widgets/app_background.dart';
import 'providers/onboarding_provider.dart';
import 'widgets/onboarding_controls.dart';
import 'widgets/onboarding_page_indicator.dart';
import 'widgets/onboarding_page_view.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  final OnboardingProvider _provider = OnboardingProvider();

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _provider.addListener(_refresh);
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  void _next() {
    if (_provider.currentPage < OnboardingContent.pages.length - 1) {
      _pageController.nextPage(
        duration: AppDimensions.onboarding.pageTransitionDuration,
        curve: Curves.easeInOut,
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Home screen is coming soon.')),
    );
  }

  void _skip() {
    _pageController.animateToPage(
      OnboardingContent.pages.length - 1,
      duration: AppDimensions.onboarding.pageTransitionDuration,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _provider.removeListener(_refresh);
    _provider.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage =
        _provider.currentPage == OnboardingContent.pages.length - 1;
    final dimensions = AppDimensions.onboarding;

    return Scaffold(
      body: SafeArea(
        child: AppBackground(
          child: Column(
            children: [
              Expanded(
                child: OnboardingPageView(
                  pageController: _pageController,
                  onPageChanged: _provider.setPage,
                ),
              ),
              OnboardingPageIndicator(
                currentPage: _provider.currentPage,
                pageCount: OnboardingContent.pages.length,
              ),
              SizedBox(height: dimensions.pageIndicatorGap),
              OnboardingControls(
                isLastPage: isLastPage,
                onSkip: _skip,
                onNext: _next,
              ),
            ],
          ),
        ),
      ),
    );
  }
}