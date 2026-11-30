// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';
import '../../common/widgets/animated_success_check_badge.dart';
import '../../common/widgets/animated_onboarding_timeline.dart';

/// Screen displayed after mechanic registration and documents are successfully submitted.
class MechanicSuccessScreen extends StatefulWidget {
  const MechanicSuccessScreen({super.key});

  @override
  State<MechanicSuccessScreen> createState() => _MechanicSuccessScreenState();
}

class _MechanicSuccessScreenState extends State<MechanicSuccessScreen> {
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
            // 1. SCROLLABLE CONTENT
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Step Progress Line on the screen (Step 5 of 5 - 100% complete)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 5,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h20,

                  // Hero Success Badge with animated checkmark and gold sparkle rings
                  const AnimatedSuccessCheckBadge(),

                  AppSpacing.h16,

                  // "Mechanic Registration Submitted!" Title
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0),
                    child: Text(
                      'Mechanic Registration\nSubmitted!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.brandGreenDark,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),

                  AppSpacing.h10,

                  // Subtitle
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 36.0),
                    child: Text(
                      'Your workshop profile, service menu, and verification documents have been submitted successfully and are now being reviewed.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 13.0,
                        height: 1.4,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),

                  AppSpacing.h20,

                  // 1. STATUS CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18.0,
                        vertical: 14.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'STATUS',
                                style: TextStyle(
                                  color: Color(0xFF94A3B8),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'Verification in Progress',
                                style: TextStyle(
                                  color: Color(0xFF1E293B),
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF3C7),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFFDE68A),
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.hourglass_top_rounded,
                                color: Color(0xFFB45309),
                                size: 19,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // 2. ONBOARDING PROGRESS CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(18.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Onboarding Progress',
                            style: TextStyle(
                              color: Color(0xFF1E293B),
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          AppSpacing.h16,
                          AnimatedOnboardingTimeline(
                            steps: [
                              OnboardingTimelineStep(
                                title: 'Registration Submitted',
                                subtitle: 'Workshop details & documentation received.',
                                icon: Icons.check_rounded,
                              ),
                              OnboardingTimelineStep(
                                title: 'Document Verification',
                                subtitle: 'Checking PAN, Aadhaar, Workshop & Bank details.',
                                icon: Icons.sync_rounded,
                              ),
                              OnboardingTimelineStep(
                                title: 'Workshop Activated',
                                subtitle: 'Start accepting vehicle service bookings.',
                                icon: Icons.handyman_rounded,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // 3. NOTICE CALLOUT CARD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 14.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7).withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(14.0),
                        border: Border.all(
                          color: const Color(0xFFFDE68A),
                          width: 1.0,
                        ),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: Color(0xFFB45309),
                          ),
                          AppSpacing.w10,
                          Expanded(
                            child: Text(
                              'Our team will verify your workshop license and documents within 24-48 hours. You will receive updates via SMS & WhatsApp once verified.',
                              style: TextStyle(
                                color: Color(0xFF78350F),
                                fontSize: 12.0,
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

                  // 4. ACTION BUTTONS
                  // Primary: Go to Dashboard →
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.offAllNamed(AppRoutes.dashboard);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brandGreenDark,
                          foregroundColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Go to Dashboard',
                              style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.arrow_forward_rounded, size: 16),
                          ],
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h12,

                  // Secondary: View Registration
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () {
                          Get.back();
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.brandGreenDark,
                          side: const BorderSide(
                            color: AppColors.brandGreenDark,
                            width: 1.2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                        ),
                        child: const Text(
                          'View Registration',
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),
                ],
              ),
            ),

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 5 of 5)
            const RegistrationHeaderBar(
              title: 'Registration Success',
              currentStep: 5,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }
}
