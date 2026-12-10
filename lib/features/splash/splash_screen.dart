import 'package:flutter/material.dart';
import '../../core/constants/asset_paths.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/routes/app_routes.dart';
import '../../core/widgets/app_background.dart';
import 'widgets/splash_branding.dart';
import 'widgets/splash_loading_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loadingController;

  @override
  void initState() {
    super.initState();
    _loadingController = AnimationController(
      vsync: this,
      duration: AppDimensions.splash.loadingDuration,
    )..addStatusListener(_handleLoadingStatus);

    _loadingController.forward();
  }

  void _handleLoadingStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
    }
  }

  @override
  void dispose() {
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.splash;
    final colors = AppColors.splash;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => AppBackground(
            showGardenDecorations: true,
            child: Stack(
              children: [
                Positioned(
                  top: constraints.maxHeight * dimensions.brandingTopFactor,
                  left: 0,
                  right: 0,
                  child: const Center(child: SplashBranding()),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: constraints.maxHeight * dimensions.illustrationTopFactor,
                  bottom: constraints.maxHeight * dimensions.illustrationBottomFactor,
                  child: Image.asset(
                    AssetPaths.splashIllustration,
                    fit: BoxFit.contain,
                    alignment: Alignment.bottomCenter,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      AssetPaths.childrenReadingTogether,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Positioned(
                  left: dimensions.horizontalInset,
                  right: dimensions.horizontalInset,
                  bottom: dimensions.bottomInset,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Learn Urdu Alphabet\nin a Fun Way!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: colors.tagline,
                          fontSize: dimensions.taglineFontSize,
                          height: dimensions.taglineLineHeight,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: dimensions.taglineLoadingSpacing),
                      SplashLoadingIndicator(
                        progress: CurvedAnimation(
                          parent: _loadingController,
                          curve: Curves.easeInOut,
                        ),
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