import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

/// Reusable branded footer for MetKart auth screens.
class AuthFooter extends StatelessWidget {
  const AuthFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Presented by ',
              style: TextStyle(
                color: AppColors.textLight.withValues(alpha: 0.8),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Text(
              'METDOX',
              style: TextStyle(
                color: AppColors.authTitleGold,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        AppSpacing.h4,
        Text(
          '© All rights reserved 2026',
          style: TextStyle(
            color: AppColors.textLight.withValues(alpha: 0.65),
            fontSize: 11,
            fontWeight: FontWeight.w400,
          ),
        ),
        AppSpacing.h4,
        const Text(
          'Made in India 🇮🇳',
          style: TextStyle(
            color: AppColors.authTitleGold,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
