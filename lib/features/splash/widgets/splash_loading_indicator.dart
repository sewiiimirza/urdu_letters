import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class SplashLoadingIndicator extends StatelessWidget {
  const SplashLoadingIndicator({super.key, required this.progress});

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.splash;
    final colors = AppColors.splash;

    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: dimensions.loadingWidth,
              height: dimensions.loadingHeight,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(dimensions.loadingRadius),
                child: LinearProgressIndicator(
                  value: progress.value,
                  backgroundColor: colors.progressTrack,
                  valueColor: AlwaysStoppedAnimation(colors.progressFill),
                  minHeight: dimensions.loadingHeight,
                ),
              ),
            ),
            SizedBox(height: dimensions.loadingLabelSpacing),
            Text(
              'Loading...',
              style: TextStyle(
                color: colors.navy,
                fontSize: dimensions.loadingLabelFontSize,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        );
      },
    );
  }
}