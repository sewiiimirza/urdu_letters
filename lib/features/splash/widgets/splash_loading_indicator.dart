import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class SplashLoadingIndicator extends StatelessWidget {
  const SplashLoadingIndicator({
    super.key,
    required this.progress,
  });

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 150,
              height: 10,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: progress.value,
                  backgroundColor: AppColors.progressTrack,
                  valueColor:
                      const AlwaysStoppedAnimation(AppColors.progressFill),
                  minHeight: 10,
                ),
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'Loading...',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        );
      },
    );
  }
}