import 'package:flutter/material.dart';
import '../../../core/widgets/app_text.dart';

// Reusable section heading used by the Home screen.
class HomeSectionTitle extends StatelessWidget {
  const HomeSectionTitle({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(title, variant: AppTextVariant.heading),
          AppText(subtitle),
        ],
      );
}
