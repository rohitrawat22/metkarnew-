// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../controllers/scrap_vendor_controller.dart';

/// Screen for KYC & Infrastructure Uploads (Image 5).
/// Contains realistic dummy previews so the user can test the complete flow immediately.
class ScrapVendorUploadsScreen extends StatefulWidget {
  const ScrapVendorUploadsScreen({super.key});

  @override
  State<ScrapVendorUploadsScreen> createState() =>
      _ScrapVendorUploadsScreenState();
}

class _ScrapVendorUploadsScreenState extends State<ScrapVendorUploadsScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ScrapVendorController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrapVendorController.ensure();
  }

  void _onProceedToPayment() {
    _controller.goToDeposit();
  }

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
        backgroundColor: const Color(0xFFF8F9FA),
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Progress Row: Step 4 of 7 Documents - 70%
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Step 4 of 7 Documents',
                              style: TextStyle(
                                color: Color(0xFF334155),
                                fontSize: 13.0,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 2.0,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDCFCE7),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: const Text(
                                '70%',
                                style: TextStyle(
                                  color: AppColors.brandGreenDark,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.h8,
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4.0),
                          child: const LinearProgressIndicator(
                            value: 0.70,
                            minHeight: 5.0,
                            backgroundColor: Color(0xFFE2E8F0),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.brandGreenDark,
                            ),
                          ),
                        ),
                        AppSpacing.h12,
                        const Text(
                          'Please upload clean, legible photos or PDFs for verification. Fields marked with * are mandatory.',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 12.0,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // 1. AADHAAR CARD (FRONT & BACK) *
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDocumentTile(
                      title: 'Aadhaar Card (Front & Back) *',
                      child: Row(
                        children: [
                          _buildThumbnailBox('Front Side'),
                          const SizedBox(width: 10),
                          _buildThumbnailBox('Back Side'),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 6.0,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(
                                color: const Color(0xFFCBD5E1),
                              ),
                            ),
                            child: const Text(
                              'Re-upload',
                              style: TextStyle(
                                color: Color(0xFF475569),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h14,

                  // 2. PAN CARD *
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDocumentTile(
                      title: 'PAN Card *',
                      child: Obx(
                        () => _buildFileUploadBox(
                          fileName: _controller.panCardFileName.value,
                          fileSize: '1.2 MB • Verified',
                          isUploaded: true,
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h14,

                  // 3. MUNICIPAL / TRADE LICENSE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDocumentTile(
                      title: 'Municipal / Trade License',
                      child: Obx(
                        () => _buildFileUploadBox(
                          fileName: _controller.tradeLicenseFileName.value,
                          fileSize: '840 KB • Attached',
                          isUploaded: true,
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h14,

                  // 4. PCB NOC / POLLUTION CLEARANCE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDocumentTile(
                      title: 'PCB NOC / Pollution Clearance',
                      child: Obx(
                        () => _buildFileUploadBox(
                          fileName: _controller.pcbNocFileName.value,
                          fileSize: '2.1 MB • Attached',
                          isUploaded: true,
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h14,

                  // 5. GODOWN / FRONT YARD LIVE GEO PHOTO *
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDocumentTile(
                      title: 'Godown / Front Yard Live Geo Photo *',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLiveCaptureCard(
                            label: 'Yard & Weighbridge Area',
                            imagePlaceholder: Icons.warehouse_rounded,
                          ),
                          AppSpacing.h6,
                          const Text(
                            'Ensure the entrance signboard & yard area clearly visible.',
                            style: TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 11.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h14,

                  // 6. DIGITAL WEIGHING SCALE PHOTO *
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDocumentTile(
                      title: 'Digital Weighing Scale Photo *',
                      child: _buildLiveCaptureCard(
                        label: 'Calibrated Scale Display (0.00 kg)',
                        imagePlaceholder: Icons.scale_rounded,
                      ),
                    ),
                  ),

                  AppSpacing.h14,

                  // 7. SIGNED UNDERTAKING CERTIFICATE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildDocumentTile(
                      title: 'Signed Undertaking Certificate',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => _buildFileUploadBox(
                              fileName: _controller.undertakingFileName.value,
                              fileSize: '450 KB • Signed & Uploaded',
                              isUploaded: true,
                            ),
                          ),
                          AppSpacing.h6,
                          GestureDetector(
                            onTap: () {
                              Get.snackbar(
                                'Template Download',
                                'Undertaking template downloaded to device.',
                                snackPosition: SnackPosition.BOTTOM,
                              );
                            },
                            child: const Text(
                              'Download Undertaking Template PDF',
                              style: TextStyle(
                                color: AppColors.authTitleGold,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h24,

                  // ACTION BUTTON: SAVE & PROCEED TO PAYMENT
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _onProceedToPayment,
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
                              'SAVE & PROCEED TO PAYMENT',
                              style: TextStyle(
                                fontSize: 14.0,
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
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. SHORT GREEN APP BAR
            const RegistrationHeaderBar(
              title: 'KYC & Infrastructure Uploads',
              showBack: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentTile({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x04000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          AppSpacing.h10,
          child,
        ],
      ),
    );
  }

  Widget _buildThumbnailBox(String label) {
    return Container(
      width: 76,
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.credit_card_rounded,
            size: 20,
            color: AppColors.brandGreenDark,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileUploadBox({
    required String fileName,
    required String fileSize,
    required bool isUploaded,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: isUploaded ? const Color(0xFFF0FDF4) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: isUploaded ? const Color(0xFF86EFAC) : const Color(0xFFCBD5E1),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isUploaded
                ? Icons.check_circle_rounded
                : Icons.cloud_upload_outlined,
            size: 20,
            color: isUploaded
                ? AppColors.brandGreenDark
                : const Color(0xFF64748B),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 12.0,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  fileSize,
                  style: TextStyle(
                    color: isUploaded
                        ? AppColors.brandGreenDark
                        : const Color(0xFF64748B),
                    fontSize: 10.5,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            decoration: BoxDecoration(
              color: isUploaded
                  ? const Color(0xFFDCFCE7)
                  : AppColors.brandGreenDark,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Text(
              isUploaded ? 'Change' : 'Upload',
              style: TextStyle(
                color: isUploaded ? AppColors.brandGreenDark : Colors.white,
                fontSize: 11.0,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveCaptureCard({
    required String label,
    required IconData imagePlaceholder,
  }) {
    return Container(
      width: double.infinity,
      height: 110,
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background graphic
          Center(
            child: Icon(imagePlaceholder, size: 58, color: Colors.white12),
          ),

          // Live Viewfinder Overlays
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 3.0,
              ),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(6.0),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // Center shutter circle
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 6.0,
            ),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(20.0),
              border: Border.all(color: Colors.white70),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.camera_alt_rounded, size: 16, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  'LIVE CAPTURE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11.0,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
