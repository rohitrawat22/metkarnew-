// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/animated_success_check_badge.dart';
import '../../common/widgets/animated_onboarding_timeline.dart';

class RestaurantSuccessScreen extends StatefulWidget {
  const RestaurantSuccessScreen({super.key});

  @override
  State<RestaurantSuccessScreen> createState() =>
      _RestaurantSuccessScreenState();
}

class _RestaurantSuccessScreenState extends State<RestaurantSuccessScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = RegistrationHeaderBar.getHeight(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT (No progress bar)
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  AppSpacing.h16,

                  // Hero Success Badge with Animated Checkmark Icon & Ripple Rings
                  const AnimatedSuccessCheckBadge(),

                  AppSpacing.h16,

                  // "Registration Submitted!" Title in Gold (Same as Shopkeeper Success)
                  const Text(
                    'Registration\nSubmitted!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                      letterSpacing: 0.3,
                    ),
                  ),

                  AppSpacing.h10,

                  // Subtitle
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40.0),
                    child: Text(
                      'Your restaurant registration has been successfully submitted for verification.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 13.5,
                        height: 1.45,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),

                  AppSpacing.h24,

                  // Registration Status Timeline Card (Mint container)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5F4EC),
                        borderRadius: BorderRadius.circular(22.0),
                        border: Border.all(
                          color: const Color(0xFFCEEBD9),
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.assignment_outlined,
                                size: 18,
                                color: AppColors.brandGreenDark,
                              ),
                              AppSpacing.w8,
                              Text(
                                'REGISTRATION STATUS',
                                style: TextStyle(
                                  color: AppColors.brandGreenDark,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ],
                          ),

                          AppSpacing.h12,

                          // "Under Review" pill badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14.0,
                              vertical: 6.0,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x08000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.circle,
                                  size: 8,
                                  color: AppColors.authTitleGold,
                                ),
                                AppSpacing.w8,
                                Text(
                                  'Under Review',
                                  style: TextStyle(
                                    color: AppColors.authTitleGold,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          AppSpacing.h16,

                          const AnimatedOnboardingTimeline(
                            steps: [
                              OnboardingTimelineStep(
                                title: 'Registration Submitted',
                                subtitle: 'Application received by our team.',
                                icon: Icons.check_rounded,
                              ),
                              OnboardingTimelineStep(
                                title: 'Document Verification',
                                subtitle: 'In Progress',
                                icon: Icons.sync_rounded,
                              ),
                              OnboardingTimelineStep(
                                title: 'Account Activation',
                                subtitle: 'Pending',
                                icon: Icons.storefront_rounded,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // Notification Note Box
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 14.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.notifications_active_outlined,
                            size: 20,
                            color: AppColors.brandGreenDark,
                          ),
                          AppSpacing.w12,
                          Expanded(
                            child: Text(
                              "We'll notify you once your restaurant is verified and ready to start receiving orders.",
                              style: TextStyle(
                                color: Color(0xFF334155),
                                fontSize: 12.5,
                                height: 1.35,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h24,

                  // Primary Action Button: Complete Profile
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.offAllNamed(AppRoutes.startJourney);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brandGreenDark,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                        ),
                        child: const Text(
                          'Complete Profile',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h12,

                  // Secondary Action Button: Go to Dashboard
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () {
                          Get.offAllNamed(AppRoutes.dashboard);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.authTitleGold,
                          side: const BorderSide(
                            color: Color(0xFFE8D375),
                            width: 1.4,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                        ),
                        child: const Text(
                          'Go to Dashboard',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. GREEN APP BAR (Centered, larger title, without back button or step badge)
            const RegistrationHeaderBar(
              title: 'Registration Success',
              showBack: false,
              centerTitle: true,
              titleFontSize: 20.0,
            ),
          ],
        ),
      ),
    );
  }
}
