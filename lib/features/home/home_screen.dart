import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/asset_paths.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/app_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  int _learningIndex = 0;

  static const _types = ['Huroof', 'Harakat', 'Jor Tor', 'Alfaaz'];
  static const _lessons = [
    [_Lesson('Alif', 'ا', 'Recognize Alif and learn its sound', '🔤'),
     _Lesson('Bay', 'ب', 'Listen and practice Bay', '📘'),
     _Lesson('Pay', 'پ', 'Recognize and pronounce Pay', '✏️'),
     _Lesson('Tay', 'ت', 'Explore the letter Tay', '🌟')],
    [_Lesson('Zabar', 'َ', 'Learn the short “a” sound', '🔊'),
     _Lesson('Zer', 'ِ', 'Learn the short “i” sound', '🎧'),
     _Lesson('Pesh', 'ُ', 'Learn the short “u” sound', '🗣️')],
    [_Lesson('Join letters', 'اب', 'Blend two letters together', '🧩'),
     _Lesson('Build a word', 'بابا', 'Read a word by joining sounds', '🧱')],
    [_Lesson('Anaar', 'انار', 'Read the word with its picture', '🍎'),
     _Lesson('Aam', 'آم', 'Listen, read and repeat', '🥭'),
     _Lesson('Kitaab', 'کتاب', 'Break a word into letters', '📚')],
  ];

  void _openLesson(_Lesson lesson) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.home.cardSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.home.sheetRadius),
        ),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.home.pagePadding,
          AppDimensions.home.sheetTopPadding,
          AppDimensions.home.pagePadding,
          AppDimensions.home.sheetBottomPadding,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(lesson.title, variant: AppTextVariant.heading),
            SizedBox(height: AppDimensions.home.sectionGap),
            AppText(lesson.urdu, variant: AppTextVariant.urduHeading,
                textDirection: TextDirection.rtl),
            SizedBox(height: AppDimensions.home.itemGap),
            AppText(lesson.description, textAlign: TextAlign.center),
            SizedBox(height: AppDimensions.home.sectionGap),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Pronunciation audio will be connected in the audio lesson step.')),
                    ),
                    icon: const Icon(Icons.volume_up_rounded),
                    label: const Text('Listen'),
                  ),
                ),
                SizedBox(width: AppDimensions.home.itemGap),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start lesson'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Scaffold(
      backgroundColor: AppColors.common.transparent,
      body: SafeArea(
        bottom: false,
        child: AppBackground(
          showGardenDecorations: true,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(d.pagePadding, d.topPadding,
                      d.pagePadding, d.contentBottomPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Header(),
                      SizedBox(height: d.sectionGap),
                      _WelcomeCard(onContinue: () => setState(() => _navIndex = 1)),
                      SizedBox(height: d.sectionGap),
                      const _SectionTitle(title: 'Let’s Learn!', subtitle: 'Choose your learning path'),
                      SizedBox(height: d.itemGap),
                      _TypeTabs(
                        items: _types,
                        selectedIndex: _learningIndex,
                        onSelected: (value) => setState(() => _learningIndex = value),
                      ),
                      SizedBox(height: d.itemGap),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _lessons[_learningIndex].length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: d.itemGap,
                          mainAxisSpacing: d.itemGap,
                          mainAxisExtent: d.lessonCardHeight,
                        ),
                        itemBuilder: (context, index) {
                          final lesson = _lessons[_learningIndex][index];
                          return _LessonCard(
                            lesson: lesson,
                            onTap: () => _openLesson(lesson),
                          );
                        },
                      ),
                      SizedBox(height: d.sectionGap),
                      const _SectionTitle(title: 'Fun Activities', subtitle: 'Practice through play'),
                      SizedBox(height: d.itemGap),
                      _ActivityTile(
                        title: 'Listen & Pronounce',
                        subtitle: 'Tap a letter or word to hear it',
                        icon: Icons.record_voice_over_rounded,
                        tint: AppColors.home.activityColors[0],
                        onTap: () => setState(() => _learningIndex = 0),
                      ),
                      _ActivityTile(
                        title: 'Writing Practice',
                        subtitle: 'Trace letters with your finger',
                        icon: Icons.draw_rounded,
                        tint: AppColors.home.activityColors[1],
                        onTap: () => _showNotice('Writing Practice'),
                      ),
                      _ActivityTile(
                        title: 'Learning Games & Quiz',
                        subtitle: 'Match, arrange and test your skills',
                        icon: Icons.extension_rounded,
                        tint: AppColors.home.activityColors[2],
                        onTap: () => setState(() => _navIndex = 2),
                      ),
                      SizedBox(height: d.sectionGap),
                      _ProgressCard(onTap: () => setState(() => _navIndex = 3)),
                    ],
                  ),
                ),
              ),
              _BottomNavigation(
                selectedIndex: _navIndex,
                onSelected: (value) => setState(() => _navIndex = value),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showNotice(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature screen is planned as the next learning flow.')),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Row(
      children: [
        CircleAvatar(
          radius: d.avatarRadius,
          backgroundColor: AppColors.home.avatarSurface,
          child: AppIcon(assetPath: AssetPaths.boyReading, size: d.avatarIconSize),
        ),
        SizedBox(width: d.itemGap),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText('Hello, Learner! 👋', variant: AppTextVariant.heading),
              AppText('Ready for a little learning?'),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.settings_rounded, color: AppColors.home.icon),
        ),
      ],
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.onContinue});
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return AppCard(
      color: AppColors.home.bannerSurface,
      borderRadius: BorderRadius.circular(d.bannerRadius),
      boxShadow: AppColors.home.cardShadow,
      padding: EdgeInsets.all(d.cardPadding),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText('Urdu Qaida', variant: AppTextVariant.heading),
                SizedBox(height: d.smallGap),
                const AppText('Learn • Practice • Play'),
                SizedBox(height: d.itemGap),
                SizedBox(
                  height: d.buttonHeight,
                  child: FilledButton(
                    onPressed: onContinue,
                    child: const Text('Continue Learning'),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: d.itemGap),
          AppIcon(assetPath: AssetPaths.childrenReadingTogether, size: d.heroIllustrationSize),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});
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

class _TypeTabs extends StatelessWidget {
  const _TypeTabs({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(items.length, (index) {
          final selected = index == selectedIndex;
          return Padding(
            padding: EdgeInsets.only(right: d.itemGap),
            child: ChoiceChip(
              label: Text(items[index]),
              selected: selected,
              onSelected: (_) => onSelected(index),
              selectedColor: AppColors.home.selectedChip,
              backgroundColor: AppColors.home.cardSurface,
              labelStyle: TextStyle(
                color: selected ? AppColors.home.selectedChipText : AppColors.home.text,
                fontWeight: FontWeight.w800,
              ),
              side: BorderSide(color: AppColors.home.cardBorder),
            ),
          );
        }),
      ),
    );
  }
}

class _Lesson {
  const _Lesson(this.title, this.urdu, this.description, this.emoji);
  final String title;
  final String urdu;
  final String description;
  final String emoji;
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({required this.lesson, required this.onTap});
  final _Lesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Material(
      color: AppColors.home.cardSurface,
      borderRadius: BorderRadius.circular(d.cardRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(d.cardRadius),
        child: Container(
          padding: EdgeInsets.all(d.cardPadding),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(d.cardRadius),
            border: Border.all(color: AppColors.home.cardBorder),
            boxShadow: AppColors.home.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(lesson.emoji, style: TextStyle(fontSize: d.lessonEmojiSize)),
              const Spacer(),
              AppText(lesson.urdu, variant: AppTextVariant.urduHeading,
                  textDirection: TextDirection.rtl),
              AppText(lesson.title, variant: AppTextVariant.heading),
              AppText(lesson.description),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tint,
    required this.onTap,
  });
  final String title;
  final String subtitle;
  final IconData icon;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Padding(
      padding: EdgeInsets.only(bottom: d.itemGap),
      child: AppCard(
        color: tint,
        borderRadius: BorderRadius.circular(d.cardRadius),
        boxShadow: AppColors.home.cardShadow,
        child: ListTile(
          onTap: onTap,
          leading: Icon(icon, color: AppColors.home.icon, size: d.activityIconSize),
          title: AppText(title, variant: AppTextVariant.heading),
          subtitle: AppText(subtitle),
          trailing: Icon(Icons.chevron_right_rounded, color: AppColors.home.icon),
        ),
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return AppCard(
      color: AppColors.home.progressSurface,
      borderRadius: BorderRadius.circular(d.cardRadius),
      boxShadow: AppColors.home.cardShadow,
      padding: EdgeInsets.all(d.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(child: AppText('My Progress', variant: AppTextVariant.heading)),
              TextButton(onPressed: onTap, child: const Text('View all')),
            ],
          ),
          const AppText('Letters learned  •  12 / 39'),
          SizedBox(height: d.smallGap),
          ClipRRect(
            borderRadius: BorderRadius.circular(d.progressRadius),
            child: LinearProgressIndicator(
              value: 12 / 39,
              minHeight: d.progressHeight,
              backgroundColor: AppColors.home.progressTrack,
              color: AppColors.home.progressFill,
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({required this.selectedIndex, required this.onSelected});
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    (label: 'Home', icon: Icons.home_rounded),
    (label: 'Learn', icon: Icons.menu_book_rounded),
    (label: 'Games', icon: Icons.sports_esports_rounded),
    (label: 'Progress', icon: Icons.emoji_events_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Container(
      padding: EdgeInsets.fromLTRB(d.pagePadding, d.navTopPadding, d.pagePadding, d.navBottomPadding),
      decoration: BoxDecoration(
        color: AppColors.home.navSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(d.navRadius)),
        boxShadow: AppColors.home.navShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items.length, (index) {
          final item = _items[index];
          final selected = index == selectedIndex;
          return InkWell(
            onTap: () => onSelected(index),
            borderRadius: BorderRadius.circular(d.navRadius),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: d.navItemPadding),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.icon,
                      color: selected ? AppColors.home.selectedNav : AppColors.home.mutedText,
                      size: d.navIconSize),
                  AppText(item.label, variant: AppTextVariant.caption,
                      style: TextStyle(color: selected ? AppColors.home.selectedNav : AppColors.home.mutedText)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
