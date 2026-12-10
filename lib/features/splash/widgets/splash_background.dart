import 'package:flutter/material.dart';
import '../../../core/widgets/app_background.dart';

/// Splash uses the shared app background so every entry screen stays consistent.
class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => AppBackground(child: child);
}