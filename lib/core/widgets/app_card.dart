import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.borderRadius,
    this.color,
    this.boxShadow,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadiusGeometry? borderRadius;
  final Color? color;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? AppColors.home.cardSurface,
        borderRadius: borderRadius ??
            BorderRadius.circular(AppDimensions.onboarding.cardTopRadius),
        boxShadow: boxShadow ?? AppColors.home.cardShadow,
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}