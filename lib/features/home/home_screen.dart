import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/asset_paths.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/app_text.dart';
import '../../core/theme/app_typography.dart';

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
    [_Lesson('Alif', 'ا', 'Recognize Alif and learn its sound', AssetPaths.alifCard, 0),
     _Lesson('Bay', 'ب', 'Listen and practice Bay', AssetPaths.bayCard, 1),
     _Lesson('Pay', 'پ', 'Recognize and pronounce Pay', AssetPaths.payCard, 2),
     _Lesson('Tay', 'ت', 'Explore the letter Tay', AssetPaths.tayCard, 3)],
    [_Lesson('Zabar', 'َ', 'Learn the short “a” sound', AssetPaths.volume, 0),
     _Lesson('Zer', 'ِ', 'Learn the short “i” sound', AssetPaths.microphone, 1),
     _Lesson('Pesh', 'ُ', 'Learn the short “u” sound', AssetPaths.play, 2)],
    [_Lesson('Join letters', 'اب', 'Blend two letters together', AssetPaths.stackedBooks, 2),
     _Lesson('Build a word', 'بابا', 'Read a word by joining sounds', AssetPaths.childrenReadingTogether, 3)],
    [_Lesson('Anaar', 'انار', 'Read the word with its picture', AssetPaths.pomegranate, 0),
     _Lesson('Aam', 'آم', 'Listen, read and repeat', AssetPaths.mango, 1),
     _Lesson('Kitaab', 'کتاب', 'Break a word into letters', AssetPaths.stackedBooks, 2)],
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
                        assetPath: AssetPaths.microphone,
                        tint: AppColors.home.activityColors[0],
                        onTap: () => setState(() => _learningIndex = 0),
                      ),
                      _ActivityTile(
                        title: 'Writing Practice',
                        subtitle: 'Trace letters with your finger',
                        assetPath: AssetPaths.stackedBooks,
                        tint: AppColors.home.activityColors[1],
                        onTap: () => _showNotice('Writing Practice'),
                      ),
                      _ActivityTile(
                        title: 'Learning Games & Quiz',
                        subtitle: 'Match, arrange and test your skills',
                        assetPath: AssetPaths.navGames,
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
        Material(
          color: AppColors.home.settingsSurface,
          shape: const CircleBorder(),
          elevation: d.lessonCardElevation / 2,
          shadowColor: AppColors.home.settingsShadow,
          child: SizedBox(
            width: d.settingsButtonSize,
            height: d.settingsButtonSize,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.settings_rounded, color: AppColors.home.icon,
                  size: d.settingsIconSize),
            ),
          ),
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
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -d.cardPadding,
            bottom: -d.cardPadding,
            child: AppIcon(assetPath: AssetPaths.flowerPatch, size: d.heroGardenHeight * 2.5),
          ),
          Positioned(
            right: d.heroGardenHeight,
            top: -d.cardPadding,
            child: AppIcon(assetPath: AssetPaths.butterfly, size: d.heroFlowerSize * 0.55),
          ),
          Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText('Urdu Qaida', variant: AppTextVariant.heading, style: AppTypography.homeHeroTitle),
                SizedBox(height: d.smallGap),
                const AppText('Learn • Practice • Play', style: AppTypography.homeHeroSubtitle),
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
          AppIcon(assetPath: AssetPaths.childrenReadingTogether, size: d.heroCharacterSize),
        ],
      ),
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
  const _Lesson(this.title, this.urdu, this.description, this.illustration, this.colorIndex);
  final String title;
  final String urdu;
  final String description;
  final String illustration;
  final int colorIndex;
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({required this.lesson, required this.onTap});
  final _Lesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    final cardColor = AppColors.home.lessonCardColors[lesson.colorIndex];
    final highlight = AppColors.home.lessonCardHighlights[lesson.colorIndex];
    return Material(
      color: cardColor,
      elevation: d.lessonCardElevation,
      shadowColor: AppColors.home.cardShadowColor,
      surfaceTintColor: AppColors.common.transparent,
      borderRadius: BorderRadius.circular(d.cardRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [highlight, cardColor],
            ),
            borderRadius: BorderRadius.circular(d.cardRadius),
            border: Border.all(color: AppColors.home.cardHighlightBorder, width: 1.2),
          ),
          child: Stack(
            children: [
              Positioned(
                top: d.smallGap,
                right: d.smallGap,
                child: Container(
                  width: d.lessonIllustrationSize + d.itemGap,
                  height: d.lessonIllustrationSize + d.itemGap,
                  decoration: BoxDecoration(
                    color: AppColors.home.iconBubble,
                    shape: BoxShape.circle,
                    boxShadow: AppColors.home.iconBubbleShadow,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(d.cardPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: AppIcon(assetPath: lesson.illustration, size: d.lessonIllustrationSize),
                    ),
                    const Spacer(),
                    AppText(lesson.urdu, variant: AppTextVariant.urduHeading,
                        textDirection: TextDirection.rtl),
                    AppText(lesson.title, variant: AppTextVariant.heading),
                    AppText(lesson.description),
                  ],
                ),
              ),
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
    required this.assetPath,
    required this.tint,
    required this.onTap,
  });
  final String title;
  final String subtitle;
  final String assetPath;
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
          leading: AppIcon(assetPath: assetPath, size: d.activityIconSize),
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
    (label: 'Home', asset: AssetPaths.navHome),
    (label: 'Learn', asset: AssetPaths.navLearn),
    (label: 'Games', asset: AssetPaths.navGames),
    (label: 'Progress', asset: AssetPaths.navProfile),
  ];

  @override
  Widget build(BuildContext context) {
    final d = AppDimensions.home;
    return Padding(
      padding: EdgeInsets.fromLTRB(d.navOuterMargin, 0, d.navOuterMargin, d.navBottomMargin),
      child: Material(
        color: AppColors.home.navSurface,
        elevation: d.navElevation,
        shadowColor: AppColors.home.navShadowColor,
        borderRadius: BorderRadius.circular(d.navRadius),
        child: Container(
          padding: EdgeInsets.fromLTRB(d.navHorizontalPadding, d.navTopPadding,
              d.navHorizontalPadding, d.navInnerBottomPadding),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(d.navRadius),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.home.navHighlight, AppColors.home.navSurface],
            ),
            border: Border.all(color: AppColors.home.navBorder),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (index) {
              final item = _items[index];
              final selected = index == selectedIndex;
              return Expanded(
                child: InkWell(
                  onTap: () => onSelected(index),
                  borderRadius: BorderRadius.circular(d.navItemRadius),
                  child: AnimatedContainer(
                    duration: d.navAnimationDuration,
                    curve: Curves.easeOutBack,
                    padding: EdgeInsets.symmetric(vertical: d.navItemVerticalPadding),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.home.navSelectedSurface : AppColors.common.transparent,
                      borderRadius: BorderRadius.circular(d.navItemRadius),
                      boxShadow: selected ? AppColors.home.navSelectedShadow : null,
                      border: selected ? Border.all(color: AppColors.home.navSelectedBorder) : null,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(
                          assetPath: item.asset,
                          size: selected ? d.navSelectedAssetSize : d.navAssetSize,
                        ),
                        SizedBox(height: d.navLabelGap),
                        AppText(
                          item.label,
                          variant: AppTextVariant.caption,
                          style: TextStyle(
                            color: selected ? AppColors.home.selectedNav : AppColors.home.mutedText,
                            fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({required this.selectedIndex, required this.onSelected});
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    (label: 'Home', asset: AssetPaths.navHome),
    (label: 'Learn', asset: AssetPaths.navLearn),
    (label: 'Games', asset: AssetPaths.navGames),
    (label: 'Progress', asset: AssetPaths.navRewards),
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
                  AppIcon(assetPath: item.asset,
                      size: selected ? d.navSelectedAssetSize : d.navAssetSize),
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
