import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

/// Screen for Scrap Vendor Platform Services & Franchise Terms of Use with Digital Signature.
///
/// Features:
/// - Standard RegistrationHeaderBar (Step 2 of 2)
/// - Step 2 progress line indicator
/// - Professionally drafted commercial terms & conditions
/// - Mandatory acceptance checkbox
/// - Interactive digital signature pad with drawing canvas and clear button
/// - Final submission leading to ScrapVendorSuccessScreen
class ScrapVendorAgreementScreen extends StatefulWidget {
  const ScrapVendorAgreementScreen({super.key});

  @override
  State<ScrapVendorAgreementScreen> createState() =>
      _ScrapVendorAgreementScreenState();
}

class _ScrapVendorAgreementScreenState
    extends State<ScrapVendorAgreementScreen> {
  final ScrollController _scrollController = ScrollController();

  bool _agreedToTerms = true;
  final List<List<Offset>> _strokes = [];

  @override
  void initState() {
    super.initState();
    // Pre-populate an initial stylized signature path so the UI looks complete out-of-the-box
    _initSampleSignature();
  }

  void _initSampleSignature() {
    _strokes.add([
      const Offset(40, 85),
      const Offset(55, 60),
      const Offset(70, 95),
      const Offset(90, 50),
      const Offset(110, 80),
      const Offset(135, 75),
      const Offset(155, 65),
      const Offset(180, 85),
      const Offset(220, 80),
    ]);
    _strokes.add([
      const Offset(65, 105),
      const Offset(195, 95),
      const Offset(240, 92),
    ]);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onAcceptAndComplete() {
    if (!_agreedToTerms) {
      Get.snackbar(
        'Agreement Required',
        'Please accept the MetKart Franchise Terms of Use to proceed.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.errorLight,
        colorText: AppColors.error,
      );
      return;
    }

    if (_strokes.isEmpty) {
      Get.snackbar(
        'Signature Required',
        'Please draw your digital signature before submitting.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.errorLight,
        colorText: AppColors.error,
      );
      return;
    }

    Get.toNamed(AppRoutes.scrapVendorDocuments);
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
            // 1. SCROLLABLE CONTENT (Layer 1: Scrolls under the green header)
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Step Progress Line on the screen (Step 4 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 4,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h16,

                  // Main Heading in Gold
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0),
                    child: Text(
                      'METKART PLATFORM SERVICES & FRANCHISE TERMS OF USE',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.authTitleGold,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),

                  AppSpacing.h6,

                  // Subtitle
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32.0),
                    child: Text(
                      'Please read, review and agree to the following terms to proceed with your onboarding.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.0,
                        height: 1.35,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= TERMS & CONDITIONS CARD =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x06000000),
                            blurRadius: 10,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Card Header Row
                          Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFE8F5E9),
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.policy_outlined,
                                    size: 18,
                                    color: AppColors.brandGreenDark,
                                  ),
                                ),
                              ),
                              AppSpacing.w10,
                              const Text(
                                'Terms & Conditions',
                                style: TextStyle(
                                  color: AppColors.brandGreenDark,
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),

                          AppSpacing.h14,

                          // Clause 1: Onboarding Fee
                          _buildProfessionalTermItem(
                            number: '1',
                            title: '₹2,000 + GST Onboarding Fee',
                            description:
                                'Non-refundable platform setup and verification fee covering digital account provisioning, territory registration, and KYC background verification.',
                          ),

                          AppSpacing.h12,

                          // Clause 2: Dynamic Territory Allocation
                          _buildProfessionalTermItem(
                            number: '2',
                            title: 'Dynamic Pincode Territory Allocation',
                            description:
                                'Exclusive operational rights for assigned territory postal codes based on algorithmic dispatch zones and localized pickup request routing.',
                          ),

                          AppSpacing.h12,

                          // Clause 3: Calibrated Digital Scales
                          _buildProfessionalTermItem(
                            number: '3',
                            title: 'Govt-Calibrated Digital Scale Mandatory',
                            description:
                                'Legal Metrology standards compliance is mandatory. All scrap weighment must be executed using certified, calibrated digital scales for 100% fair pricing.',
                          ),

                          AppSpacing.h12,

                          // Clause 4: Anti-Illicit Goods Policy
                          _buildProfessionalTermItem(
                            number: '4',
                            title: 'Zero Tolerance for Stolen / Illicit Goods',
                            description:
                                'Strict prohibition of stolen, hazardous, or unverified items. The vendor assumes full legal liability and agrees to maintain detailed physical acquisition logs.',
                          ),

                          AppSpacing.h12,

                          // Clause 5: Standardized Fair Pricing
                          _buildProfessionalTermItem(
                            number: '5',
                            title: 'Transparent Market Rate Index',
                            description:
                                'Scrap buyback rates must strictly adhere to the daily MetKart platform benchmark index, ensuring complete customer invoice transparency.',
                          ),

                          AppSpacing.h12,

                          // Clause 6: Financial Settlement
                          _buildProfessionalTermItem(
                            number: '6',
                            title: 'Automated Payout & Bank Settlement',
                            description:
                                'Direct-to-bank settlements processed on automated cycles via IMPS/NEFT with verified digital receipt generation for every completed transaction.',
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= DECLARATION CHECKBOX =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 12.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14.0),
                        border: Border.all(
                          color: _agreedToTerms
                              ? AppColors.brandGreenDark.withValues(alpha: 0.5)
                              : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 22,
                            height: 22,
                            child: Checkbox(
                              value: _agreedToTerms,
                              activeColor: AppColors.brandGreenDark,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              onChanged: (val) {
                                setState(() {
                                  _agreedToTerms = val ?? false;
                                });
                              },
                            ),
                          ),
                          AppSpacing.w10,
                          const Expanded(
                            child: Text(
                              'I have read and agree to the MetKart Franchise Terms of Use.',
                              style: TextStyle(
                                color: Color(0xFF1E293B),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= DIGITAL SIGNATURE PAD =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x06000000),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Pad Header Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.draw_outlined,
                                    size: 18,
                                    color: AppColors.brandGreenDark,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Draw your digital signature here',
                                    style: TextStyle(
                                      color: Color(0xFF1E293B),
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _strokes.clear();
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                    vertical: 4.0,
                                  ),
                                  child: const Text(
                                    'Clear',
                                    style: TextStyle(
                                      color: Color(0xFFEF4444),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          AppSpacing.h12,

                          // Interactive Drawing Canvas with Dashed Border Look
                          Container(
                            height: 155,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFBFBFB),
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: const Color(0xFFCBD5E1),
                                style: BorderStyle.solid,
                                width: 1.2,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12.0),
                              child: Stack(
                                children: [
                                  // Gesture Canvas for freehand drawing
                                  GestureDetector(
                                    onPanStart: (details) {
                                      setState(() {
                                        _strokes.add([details.localPosition]);
                                      });
                                    },
                                    onPanUpdate: (details) {
                                      setState(() {
                                        if (_strokes.isNotEmpty) {
                                          _strokes.last.add(details.localPosition);
                                        }
                                      });
                                    },
                                    child: CustomPaint(
                                      painter: _SignaturePainter(_strokes),
                                      size: Size.infinite,
                                    ),
                                  ),

                                  // Watermark placeholder text at bottom
                                  Positioned(
                                    bottom: 10,
                                    left: 0,
                                    right: 0,
                                    child: Center(
                                      child: Text(
                                        _strokes.isEmpty
                                            ? 'Sign within the dashed area'
                                            : 'Digitally verified signature',
                                        style: TextStyle(
                                          color: _strokes.isEmpty
                                              ? const Color(0xFF94A3B8)
                                              : AppColors.brandGreenDark
                                                  .withValues(alpha: 0.5),
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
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

                  AppSpacing.h20,

                  // ================= ACTION BUTTON =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _onAcceptAndComplete,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brandGreenDark,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Accept & Continue to Documents',
                              style: TextStyle(
                                fontSize: 14.5,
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

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 4 of 5)
            const RegistrationHeaderBar(
              title: 'Digital Agreement',
              currentStep: 4,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // Helper for numbering and professional text formatting
  Widget _buildProfessionalTermItem({
    required String number,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          margin: const EdgeInsets.only(top: 1.0),
          decoration: const BoxDecoration(
            color: Color(0xFFE5A93C),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        AppSpacing.w10,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.authTitleGold,
                  fontSize: 13.0,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFF475569),
                  fontSize: 11.5,
                  height: 1.35,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Custom painter for smooth interactive freehand digital signatures.
class _SignaturePainter extends CustomPainter {
  final List<List<Offset>> strokes;

  _SignaturePainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.brandGreenDark
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 2.4;

    for (final stroke in strokes) {
      if (stroke.length > 1) {
        for (int i = 0; i < stroke.length - 1; i++) {
          canvas.drawLine(stroke[i], stroke[i + 1], paint);
        }
      } else if (stroke.length == 1) {
        canvas.drawCircle(stroke[0], 1.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SignaturePainter oldDelegate) => true;
}
