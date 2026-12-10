import 'package:flutter/material.dart';
import '../theme/app_typography.dart';

enum AppTextVariant { logoFallback, heading, urduHeading, body, button, caption, splashTagline }

class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    super.key,
    this.variant = AppTextVariant.body,
    this.textAlign,
    this.textDirection,
    this.style,
  });

  final String text;
  final AppTextVariant variant;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final baseStyle = switch (variant) {
      AppTextVariant.logoFallback => AppTypography.logoFallback,
      AppTextVariant.heading => AppTypography.heading,
      AppTextVariant.urduHeading => AppTypography.urduHeading,
      AppTextVariant.body => AppTypography.body,
      AppTextVariant.button => AppTypography.button,
      AppTextVariant.caption => AppTypography.caption,
      AppTextVariant.splashTagline => AppTypography.splashTagline,
    };

    return Text(
      text,
      textAlign: textAlign,
      textDirection: textDirection,
      style: baseStyle.merge(style),
    );
  }
}