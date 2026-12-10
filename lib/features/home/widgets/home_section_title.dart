import '../../../core/widgets/app_text.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({required this.title, required this.subtitle});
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
