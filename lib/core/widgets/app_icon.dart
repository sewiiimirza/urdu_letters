import 'package:flutter/material.dart';

/// Asset-backed icon. Always pass an AssetPaths constant rather than a raw path.
class AppIcon extends StatelessWidget {
  const AppIcon({
    super.key,
    required this.assetPath,
    this.size = 24,
    this.fit = BoxFit.contain,
  });

  final String assetPath;
  final double size;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => Image.asset(
        assetPath,
        width: size,
        height: size,
        fit: fit,
      );
}