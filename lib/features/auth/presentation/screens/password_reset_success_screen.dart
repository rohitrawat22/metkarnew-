import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../widgets/two_tone_auth_scaffold.dart';

class PasswordResetSuccessScreen extends StatelessWidget {
  const PasswordResetSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TwoToneAuthScaffold(
      cardContent: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSpacing.h8,

          // Large Success Badge (Green circle with golden checkmark)
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: AppColors.checkmarkGreenBg,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.check_rounded,
                color: AppColors.checkmarkGold,
                size: 38,
              ),
            ),
          ),

          AppSpacing.h20,

          // Title
          const Text(
            'Password Reset\nSuccessfully!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
              height: 1.3,
            ),
          ),

          AppSpacing.h12,

          // Subtitle
          const Text(
            'Your password has been updated successfully. You can now sign in with your new password to manage your inventory and process ecological orders.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              height: 1.5,
            ),
          ),

          AppSpacing.h24,

          // Continue to Sign In Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => Get.offAllNamed(AppRoutes.login),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.authButtonGreen,
                foregroundColor: AppColors.textLight,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Continue to Sign In',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                  AppSpacing.w8,
                  Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
            ),
          ),

          AppSpacing.h24,

          // Stepper / Completion dots [ · · ▬ ]
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Color(0xFFCBD5E1),
                  shape: BoxShape.circle,
                ),
              ),
              AppSpacing.w8,
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Color(0xFFCBD5E1),
                  shape: BoxShape.circle,
                ),
              ),
              AppSpacing.w8,
              Container(
                width: 16,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.authButtonGreen,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ],
          ),

          AppSpacing.h8,
        ],
      ),
    );
  }
}
