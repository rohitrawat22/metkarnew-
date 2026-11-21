import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../controllers/auth_controller.dart';
import '../widgets/auth_footer.dart';
import '../widgets/otp_input_fields.dart';

class VerifyOtpScreen extends StatelessWidget {
  final String email;
  const VerifyOtpScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.brandGreen,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                        vertical: 16.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppSpacing.h16,

                          // 1. Centered MetKart Logo
                          SizedBox(
                            width: 190,
                            height: 140,
                            child: Image.asset(
                              AppAssets.logo,
                              fit: BoxFit.contain,
                            ),
                          ),

                          AppSpacing.h16,

                          // 2. White Auth Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                              vertical: 28.0,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(28.0),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x29000000),
                                  blurRadius: 20,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Title
                                const Text(
                                  'Verify OTP',
                                  style: TextStyle(
                                    color: AppColors.authTitleGold,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                  ),
                                ),

                                AppSpacing.h12,

                                // Subtitle with destination email and edit pencil
                                const Text(
                                  "We've sent a verification code to",
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),

                                AppSpacing.h4,

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      controller.emailController.text.isNotEmpty
                                          ? controller.emailController.text
                                          : 'vendor@domain.com',
                                      style: const TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    AppSpacing.w4,
                                    GestureDetector(
                                      onTap: () => Get.back(),
                                      child: const Icon(
                                        Icons.edit_outlined,
                                        color: AppColors.authButtonGreen,
                                        size: 16,
                                      ),
                                    ),
                                  ],
                                ),

                                AppSpacing.h24,

                                // 6 OTP Digit Input Boxes
                                OtpInputFields(
                                  controllers: controller.otpControllers,
                                  focusNodes: controller.otpFocusNodes,
                                ),

                                AppSpacing.h20,

                                // Resend Timer
                                Obx(
                                  () => GestureDetector(
                                    onTap: controller.canResend.value
                                        ? controller.resendOtp
                                        : null,
                                    child: RichText(
                                      text: TextSpan(
                                        text: 'Resend OTP in ',
                                        style: const TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 13,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: controller.formattedTimer,
                                            style: TextStyle(
                                              color: controller.canResend.value
                                                  ? AppColors.authButtonGreen
                                                  : AppColors.textPrimary,
                                              fontWeight: FontWeight.w700,
                                              decoration:
                                                  controller.canResend.value
                                                  ? TextDecoration.underline
                                                  : TextDecoration.none,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                AppSpacing.h24,

                                // Verify OTP Button
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: Obx(
                                    () => ElevatedButton(
                                      onPressed: () {
                                        if (controller.isLoading.value) {
                                          return;
                                        } else {
                                          controller.verifyOtp(mail: email);
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            AppColors.authButtonGreen,
                                        foregroundColor: AppColors.textLight,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                      ),
                                      child: controller.isLoading.value
                                          ? const SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2.2,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                      Color
                                                    >(Colors.white),
                                              ),
                                            )
                                          : const Text(
                                              'Verify OTP',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.3,
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Spacer(),

                          // 3. Branded Footer
                          const AuthFooter(),
                          AppSpacing.h12,
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
