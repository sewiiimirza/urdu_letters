import 'package:flutter/material.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/constants/app_colors.dart';

class SplashBranding extends StatelessWidget {
  const SplashBranding({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          AssetPaths.logo,
          width: 238,
          height: 150,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Text(
            'Little Learners',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize:  fortyEight,
              height: 0.98,
              fontWeight: FontWeight.w900,
              color: AppColors.navy,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.yellow,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x334B2A85),
                blurRadius: 7,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: const Text(
            'حروف تہجی',
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 23,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}

const double fortyEight = 48;