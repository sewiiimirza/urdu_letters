import 'package:flutter/material.dart';
import 'widgets/app_bottom_navigation.dart';

class NavigationScreen extends StatelessWidget {
  const NavigationScreen({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return AppBottomNavigation(
      selectedIndex: selectedIndex,
      onSelected: onSelected,
    );
  }
}
