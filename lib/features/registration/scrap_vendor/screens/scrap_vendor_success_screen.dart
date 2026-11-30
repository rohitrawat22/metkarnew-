// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../controllers/scrap_vendor_controller.dart';
import '../widgets/scrap_header_bar.dart';

/// Screen 5 in Figma: Phase 2 Complete / Confirmation.
///
/// Features:
/// - Curved Green MetKart Header Bar
/// - Success Checkmark Badge
/// - "Agreement Digitally Signed Successfully!"
/// - Document ID: #MK-AG-2024-8892 & Signed Date
/// - "Download Signed PDF" button
/// - Final Action Button: "Proceed to Franchise Activation / Payment"
/// - **FINAL API SUBMISSION TRIGGER**: Submits onboarding form to backend API
///   identically to shopkeeper onboarding submit.
class ScrapVendorSuccessScreen extends StatefulWidget {
  const ScrapVendorSuccessScreen({super.key});

  @override
  State<ScrapVendorSuccessScreen> createState() =>
      _ScrapVendorSuccessScreenState();
}

class _ScrapVendorSuccessScreenState extends State<ScrapVendorSuccessScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ScrapVendorController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrapVendorController.ensure();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onDownloadPdf() {
    Get.snackbar(
      'Download Complete',
      'Agreement #${_controller.agreementDocId.value}.pdf downloaded to device.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.brandGreenDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
      icon: const Icon(Icons.check_circle_outline, color: Colors.white),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        body: SingleChildScrollView(
          controller: _scrollController,
          physics: const ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. CURVED GREEN METKART HEADER BAR
              const ScrapHeaderBar(showBack: false),

              AppSpacing.h24,

              // 2. MAIN WHITE SUCCESS CARD (Matching Figma Screen 5)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22.0,
                    vertical: 26.0,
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
                      // Green circular checkmark badge
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.brandGreenDark.withValues(
                              alpha: 0.25,
                            ),
                            width: 2.0,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.check_rounded,
                            color: AppColors.brandGreenDark,
                            size: 34,
                          ),
                        ),
                      ),

                      AppSpacing.h16,

                      // Title in Gold
                      const Text(
                        'Agreement Digitally\nSigned Successfully!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.authTitleGold,
                          fontSize: 20.0,
                          fontWeight: FontWeight.w800,
                          height: 1.25,
                          letterSpacing: 0.2,
                        ),
                      ),

                      AppSpacing.h8,

                      // Subtitle
                      const Text(
                        'Your franchise agreement has been recorded and secured.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 12.5,
                          height: 1.35,
                        ),
                      ),

                      AppSpacing.h24,

                      // Document Summary Table Box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFBFBFB),
                          borderRadius: BorderRadius.circular(16.0),
                          border: Border.all(color: const Color(0xFFF1F5F9)),
                        ),
                        child: Column(
                          children: [
                            // Row 1: Document ID
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Document ID',
                                  style: TextStyle(
                                    color: Color(0xFF64748B),
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Obx(
                                  () => Text(
                                    _controller.agreementDocId.value,
                                    style: const TextStyle(
                                      color: AppColors.authTitleGold,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.0),
                              child: Divider(
                                color: Color(0xFFE2E8F0),
                                height: 1,
                                thickness: 1,
                              ),
                            ),

                            // Row 2: Signed Date
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Signed Date',
                                  style: TextStyle(
                                    color: Color(0xFF64748B),
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Obx(
                                  () => Text(
                                    _controller.signedDateText.value,
                                    style: const TextStyle(
                                      color: AppColors.authTitleGold,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      AppSpacing.h16,

                      // Download Signed PDF button
                      InkWell(
                        onTap: _onDownloadPdf,
                        borderRadius: BorderRadius.circular(12.0),
                        child: Container(
                          width: double.infinity,
                          height: 46,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.file_download_outlined,
                                color: AppColors.brandGreenDark,
                                size: 19,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Download Signed PDF',
                                style: TextStyle(
                                  color: AppColors.brandGreenDark,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              AppSpacing.h24,

              // 3. DUAL ACTION BUTTONS (Submit Directly or Proceed to KYC Form)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: Obx(() {
                        final isBusy = _controller.isSubmitting.value;

                        return ElevatedButton(
                          onPressed: isBusy
                              ? null
                              : () {
                                  _controller.submitScrapOnboarding();
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brandGreenDark,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                          child: isBusy
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.cloud_upload_outlined, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'Submit & Activate Franchise',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.2,
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Icon(Icons.arrow_forward_rounded, size: 18),
                                  ],
                                ),
                        );
                      }),
                    ),
                    AppSpacing.h12,
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          _controller.goToKyc();
                        },
                        icon: const Icon(
                          Icons.assignment_outlined,
                          size: 18,
                          color: AppColors.brandGreenDark,
                        ),
                        label: const Text(
                          'Review Full KYC & Uploads Form',
                          style: TextStyle(
                            color: AppColors.brandGreenDark,
                            fontSize: 13.0,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: AppColors.brandGreenDark,
                            width: 1.4,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                          backgroundColor: const Color(0xFFF1F8F5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              AppSpacing.h32,
            ],
          ),
        ),
      ),
    );
  }
}
