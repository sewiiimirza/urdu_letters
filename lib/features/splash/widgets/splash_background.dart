import 'package:flutter/material.dart';
import '../../../core/widgets/app_background.dart';

/// Backwards-compatible feature wrapper around the shared app background.
class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => AppBackground(child: child);
}