import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Reusable code-drawn background shared by splash and onboarding screens.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.splash.skyTop, AppColors.splash.skyBottom],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const Positioned(top: 42, left: -28, child: _Cloud(width: 116, height: 42)),
          const Positioned(top: 88, right: -22, child: _Cloud(width: 104, height: 38)),
          const Positioned(top: 160, left: -42, child: _Cloud(width: 110, height: 38)),
          child,
        ],
      ),
    );
  }
}

class _Cloud extends StatelessWidget {
  const _Cloud({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.splash.cloud,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: AppColors.splash.cloudShadow,
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
      ),
    );
  }
}