// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';

/// Screen displayed after Scrap Vendor Territory Inquiry is submitted (Image 1).
class ScrapVendorInquirySuccessScreen extends StatelessWidget {
  const ScrapVendorInquirySuccessScreen({super.key});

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
        backgroundColor: const Color(0xFFFAFAFA),
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT
            SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(height: headerHeight + 20.0),

                  // Main White Content Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22.0,
                        vertical: 28.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x08000000),
                            blurRadius: 16,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Title
                          const Text(
                            'Inquiry Submitted\nSuccessfully!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.authTitleGold,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              height: 1.25,
                              letterSpacing: 0.2,
                            ),
                          ),

                          AppSpacing.h12,

                          // Request ID Pill Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14.0,
                              vertical: 5.0,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.brandGreenDark,
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            child: const Text(
                              'Request ID: #MK-1024',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),

                          AppSpacing.h20,

                          // Light Green Info Callout Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F8F5),
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(color: const Color(0xFFD1E7DD)),
                            ),
                            child: const Text(
                              'Thank you! Our Expansion Team will review your Pincode availability within 24 Hours. Once approved, you will receive an SMS/WhatsApp link to complete permanent KYC.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF1E3A2F),
                                fontSize: 12.5,
                                height: 1.45,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          AppSpacing.h24,

                          // Timeline Steps
                          _buildTimeline(),

                          const SizedBox(height: 28),

                          // Primary Action Button: Continue to KYC
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                Get.toNamed(AppRoutes.scrapVendorKyc);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.brandGreenDark,
                                foregroundColor: Colors.white,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'CONTINUE TO PERMANENT KYC',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Icon(Icons.arrow_forward_rounded, size: 18),
                                ],
                              ),
                            ),
                          ),

                          AppSpacing.h12,

                          // Return to Home Text Button
                          TextButton(
                            onPressed: () {
                              Get.offAllNamed(AppRoutes.startJourney);
                            },
                            child: const Text(
                              'RETURN TO HOME',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 13.0,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. SHORT GREEN APP BAR
            const RegistrationHeaderBar(
              title: 'Inquiry Status',
              showBack: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline() {
    return Column(
      children: [
        // Step 1: Inquiry Submitted (Completed)
        _buildTimelineItem(
          icon: Icons.check,
          iconBg: AppColors.brandGreenDark,
          iconColor: Colors.white,
          title: 'Inquiry Submitted',
          subtitle: 'Received on Oct 25, 2024',
          isCompleted: true,
          showConnector: true,
          connectorColor: AppColors.brandGreenDark,
        ),

        // Step 2: Territory Availability Check (In Progress)
        _buildTimelineItem(
          isRing: true,
          ringColor: AppColors.authTitleGold,
          title: 'Territory Availability Check',
          subtitle: 'IN PROGRESS',
          subtitleColor: AppColors.authTitleGold,
          isCompleted: false,
          showConnector: true,
          connectorColor: const Color(0xFFCBD5E1),
        ),

        // Step 3: KYC Invitation Link (Pending)
        _buildTimelineItem(
          isRing: true,
          ringColor: const Color(0xFFCBD5E1),
          title: 'KYC Invitation Link',
          subtitle: 'PENDING',
          subtitleColor: const Color(0xFF94A3B8),
          isCompleted: false,
          showConnector: false,
          connectorColor: Colors.transparent,
        ),
      ],
    );
  }

  Widget _buildTimelineItem({
    IconData? icon,
    Color? iconBg,
    Color? iconColor,
    bool isRing = false,
    Color? ringColor,
    required String title,
    required String subtitle,
    Color? subtitleColor,
    bool isCompleted = false,
    bool showConnector = true,
    required Color connectorColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            if (isRing)
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ringColor ?? const Color(0xFFCBD5E1),
                    width: 2.5,
                  ),
                ),
                child: Center(
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: ringColor ?? const Color(0xFFCBD5E1),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              )
            else
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: iconBg ?? AppColors.brandGreenDark,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    icon ?? Icons.check,
                    color: iconColor ?? Colors.white,
                    size: 15,
                  ),
                ),
              ),
            if (showConnector)
              Container(
                width: 2.0,
                height: 36,
                color: connectorColor,
              ),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: isCompleted
                        ? AppColors.brandGreenDark
                        : const Color(0xFF1E293B),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: subtitleColor ?? const Color(0xFF64748B),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
