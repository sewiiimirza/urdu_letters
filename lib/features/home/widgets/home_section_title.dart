import '../../../core/widgets/app_text.dart';

class HomeHomeSectionTitle extends StatelessWidget {
  const HomeSectionTitle({required this.title, required this.subtitle});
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
