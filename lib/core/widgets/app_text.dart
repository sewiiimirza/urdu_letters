import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';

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
      AppTextVariant.logoFallback => AppTextStyles.logoFallback,
      AppTextVariant.heading => AppTextStyles.heading,
      AppTextVariant.urduHeading => AppTextStyles.urduHeading,
      AppTextVariant.body => AppTextStyles.body,
      AppTextVariant.button => AppTextStyles.button,
      AppTextVariant.caption => AppTextStyles.caption,
      AppTextVariant.splashTagline => AppTextStyles.splashTagline,
    };

    return Text(
      text,
      textAlign: textAlign,
      textDirection: textDirection,
      style: baseStyle.merge(style),
    );
  }
}