import 'package:flutter/material.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_colors.dart';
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
    final dimensions = AppDimensions.onboarding;
    final isLastPage =
        _provider.currentPage == OnboardingContent.pages.length - 1;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => AppBackground(
            showGardenDecorations: true,
            child: Stack(
              children: [
                Positioned(
                  left: dimensions.cardSideInset,
                  right: dimensions.cardSideInset,
                  bottom: 0,
                  height: constraints.maxHeight * dimensions.cardHeightFactor,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.common.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(dimensions.cardTopRadius),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.splash.cloudShadow,
                          blurRadius: 16,
                          offset: const Offset(0, -3),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  bottom: 0,
                  width: dimensions.foregroundGardenLeftWidth,
                  height: dimensions.foregroundGardenHeight,
                  child: IgnorePointer(
                    child: Image.asset(
                      'assets/decorations/flower_bush.png',
                      fit: BoxFit.contain,
                      alignment: Alignment.bottomLeft,
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  width: dimensions.foregroundGardenRightWidth,
                  height: dimensions.foregroundGardenHeight,
                  child: IgnorePointer(
                    child: Image.asset(
                      'assets/decorations/flower_patch.png',
                      fit: BoxFit.contain,
                      alignment: Alignment.bottomRight,
                    ),
                  ),
                ),
                Positioned.fill(
                  bottom: dimensions.pageContentBottomInset,
                  child: OnboardingPageView(
                    pageController: _pageController,
                    onPageChanged: _provider.setPage,
                  ),
                ),
                Positioned(
                  left: dimensions.controlsHorizontalPadding,
                  right: dimensions.controlsHorizontalPadding,
                  bottom: dimensions.controlsBottomPadding,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}