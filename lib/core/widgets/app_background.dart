import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

/// Reusable, code-drawn sky background shared by app entry screens.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dimensions = AppDimensions.background;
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
          Positioned(
            top: dimensions.cloudOneTop,
            left: dimensions.cloudOneLeft,
            child: _Cloud(width: dimensions.cloudOneWidth, height: dimensions.cloudOneHeight),
          ),
          Positioned(
            top: dimensions.cloudTwoTop,
            right: dimensions.cloudTwoRight,
            child: _Cloud(width: dimensions.cloudTwoWidth, height: dimensions.cloudTwoHeight),
          ),
          Positioned(
            top: dimensions.cloudThreeTop,
            left: dimensions.cloudThreeLeft,
            child: _Cloud(width: dimensions.cloudThreeWidth, height: dimensions.cloudThreeHeight),
          ),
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
    final dimensions = AppDimensions.background;
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.splash.cloud,
          borderRadius: BorderRadius.circular(dimensions.cloudRadius),
          boxShadow: [
            BoxShadow(
              color: AppColors.splash.cloudShadow,
              blurRadius: dimensions.cloudShadowBlur,
              offset: Offset(0, dimensions.cloudShadowOffset),
            ),
          ],
        ),
      ),
    );
  }
}