import 'package:flutter/material.dart';
import '../../core/constants/asset_paths.dart';
import '../../core/constants/app_colors.dart';
import 'widgets/splash_background.dart';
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
      duration: const Duration(milliseconds: 2600),
    )..forward();
  }

  @override
  void dispose() {
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SplashBackground(
              child: Stack(
                children: [
                  Positioned(
                    top: constraints.maxHeight * 0.025,
                    left: 0,
                    right: 0,
                    child: const Center(child: SplashBranding()),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: constraints.maxHeight * 0.29,
                    bottom: constraints.maxHeight * 0.105,
                    child: Image.asset(
                      AssetPaths.splashIllustration,
                      fit: BoxFit.contain,
                      alignment: Alignment.bottomCenter,
                      errorBuilder: (context, error, stackTrace) =>
                          const _IllustrationFallback(),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 8,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Learn Urdu Alphabet\nin a Fun Way!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.navy,
                            fontSize: 15,
                            height: 1.15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 9),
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
            );
          },
        ),
      ),
    );
  }
}

class _IllustrationFallback extends StatelessWidget {
  const _IllustrationFallback();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AssetPaths.childrenReadingTogether,
        fit: BoxFit.contain,
      ),
    );
  }
}