import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';

import '../../common/widgets/animated_success_check_badge.dart';
import '../../common/widgets/registration_header_bar.dart';

/// Registration Success Screen for Scrap Vendor (Franchise Partner).
/// Displays the digitally signed agreement confirmation matching the design mockup.
class ScrapVendorSuccessScreen extends StatefulWidget {
  const ScrapVendorSuccessScreen({super.key});

  @override
  State<ScrapVendorSuccessScreen> createState() =>
      _ScrapVendorSuccessScreenState();
}

class _ScrapVendorSuccessScreenState extends State<ScrapVendorSuccessScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onDownloadPdf() {
    Get.snackbar(
      'Download Complete',
      'Agreement #MK-AG-2024-8892.pdf downloaded successfully.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.brandGreenDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
      icon: const Icon(
        Icons.check_circle_outline,
        color: Colors.white,
      ),
    );
  }

  void _onProceedToActivation() {
    // Navigate to the 5-screen Scrap Vendor Franchise Activation pipeline
    Get.toNamed(AppRoutes.scrapVendorInquirySuccess);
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
        backgroundColor: const Color(0xFFFAFAFA),
        body: Stack(
          children: [
            // 1. SCROLLABLE BODY CONTENT
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                    // Animated Success Badge with celebratory pop, ripples, and sparkles
                    const AnimatedSuccessCheckBadge(),

                    AppSpacing.h20,

                    // "Agreement Digitally Signed Successfully!" Title
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        'Agreement Digitally\nSigned Successfully!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.authTitleGold,
                          fontSize: 23,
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
                        'Your franchise agreement has been recorded and secured.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 13.5,
                          height: 1.4,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    AppSpacing.h24,

                    // SUMMARY CARD
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 20.0,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22.0),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x06000000),
                              blurRadius: 14,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Row 1: Document ID
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Document ID',
                                  style: TextStyle(
                                    color: Color(0xFF64748B),
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '#MK-AG-2024-8892',
                                  style: TextStyle(
                                    color: AppColors.authTitleGold,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),

                            // Thin Divider
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 14.0),
                              child: Divider(
                                color: Color(0xFFF1F5F9),
                                height: 1,
                                thickness: 1,
                              ),
                            ),

                            // Row 2: Signed Date
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Signed Date',
                                  style: TextStyle(
                                    color: Color(0xFF64748B),
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'Oct 25, 2024, 02:30 PM',
                                  style: TextStyle(
                                    color: AppColors.authTitleGold,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            // Download Signed PDF button
                            Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _onDownloadPdf,
                                borderRadius: BorderRadius.circular(12.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF4F6F8),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.file_download_outlined,
                                        color: AppColors.brandGreenDark,
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        'Download Signed PDF',
                                        style: TextStyle(
                                          color: AppColors.brandGreenDark,
                                          fontSize: 14.0,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // 3. ACTION BUTTON: PROCEED TO FRANCHISE ACTIVATION / PAYMENT
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _onProceedToActivation,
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
                                'Proceed to Franchise Activation / Payment',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward_rounded, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ),

                    AppSpacing.h32,
                  ],
                ),
              ),

            // 2. GREEN APP BAR (Layer 2: Positioned on top)
            const RegistrationHeaderBar(
              title: 'MetKart Agreement',
              showBack: true,
            ),
          ],
        ),
      ),
    );
  }
}
