// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../controllers/scrap_vendor_controller.dart';
import '../widgets/scrap_header_bar.dart';

/// Screen 4 in Figma: Phase 2 - Digital Agreement & Signature.
///
/// Features:
/// - Curved Green MetKart Header
/// - 'Step 2: Digital Agreement' pill
/// - Gold Title: 'METKART PLATFORM SERVICES & FRANCHISE TERMS OF USE'
/// - Terms & Conditions (1: Onboarding Fee, 2: Dynamic Pincode, 3: Calibrated Digital Scale, 4: Zero Tolerance Policy)
/// - Declaration checkbox
/// - Freehand digital signature canvas with Clear button
/// - 'Accept & Complete Sign' CTA button
class ScrapVendorAgreementScreen extends StatefulWidget {
  const ScrapVendorAgreementScreen({super.key});

  @override
  State<ScrapVendorAgreementScreen> createState() =>
      _ScrapVendorAgreementScreenState();
}

class _ScrapVendorAgreementScreenState
    extends State<ScrapVendorAgreementScreen> {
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
              const ScrapHeaderBar(showBack: true),

              AppSpacing.h16,

              // 2. STEP 2: DIGITAL AGREEMENT PILL
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14.0,
                  vertical: 5.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: const Color(0xFFFDE68A)),
                ),
                child: const Text(
                  'Step 2: Digital Agreement',
                  style: TextStyle(
                    color: Color(0xFFB45309),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
              ),

              AppSpacing.h12,

              // 3. MAIN HEADING IN GOLD (Matching Figma Screen 4)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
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
                padding: EdgeInsets.symmetric(horizontal: 28.0),
                child: Text(
                  'Please read and agree to the following terms to proceed with your onboarding.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12.0,
                    height: 1.35,
                  ),
                ),
              ),

              AppSpacing.h16,

              // 4. TERMS & CONDITIONS CARD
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
                      // Header Row
                      const Row(
                        children: [
                          Icon(
                            Icons.gavel_outlined,
                            size: 18,
                            color: AppColors.brandGreenDark,
                          ),
                          SizedBox(width: 8),
                          Text(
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

                      // Term 1
                      _buildTermItem(
                        number: '1',
                        title: '₹2,000 + GST Onboarding Fee',
                        description:
                            'Non-refundable setup fee for platform integration and initial account provisioning.',
                      ),

                      AppSpacing.h12,

                      // Term 2
                      _buildTermItem(
                        number: '2',
                        title: 'Dynamic Pincode',
                        description:
                            'Allocation rights for assigned territory operational hold on local trade calculation dispatch delivery radius.',
                      ),

                      AppSpacing.h12,

                      // Term 3
                      _buildTermItem(
                        number: '3',
                        title: 'Govt-Calibrated Digital Scale Mandatory',
                        description:
                            'Legal Metrology guidelines: You must use certified equipment for all physical buyer weighment.',
                      ),

                      AppSpacing.h12,

                      // Term 4
                      _buildTermItem(
                        number: '4',
                        title: 'Zero Tolerance Policy',
                        description:
                            'Strict prohibition of stolen, illicit or non-permitted materials with state pollution compliance.',
                      ),
                    ],
                  ),
                ),
              ),

              AppSpacing.h16,

              // 5. DECLARATION CHECKBOX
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
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Obx(() => Row(
                        children: [
                          SizedBox(
                            width: 22,
                            height: 22,
                            child: Checkbox(
                              value: _controller.agreedToTerms.value,
                              activeColor: AppColors.brandGreenDark,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              onChanged: (val) {
                                _controller.agreedToTerms.value = val ?? false;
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
                      )),
                ),
              ),

              AppSpacing.h16,

              // 6. FREEHAND DIGITAL SIGNATURE PAD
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
                                _controller.clearSignature();
                              });
                            },
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 6.0,
                                vertical: 2.0,
                              ),
                              child: Text(
                                'Clear',
                                style: TextStyle(
                                  color: Color(0xFFEF4444),
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      AppSpacing.h12,

                      // Interactive Drawing Canvas
                      Container(
                        height: 155,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFBFBFB),
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(
                            color: const Color(0xFFCBD5E1),
                            width: 1.2,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: Stack(
                            children: [
                              GestureDetector(
                                onPanStart: (details) {
                                  setState(() {
                                    _controller.signatureStrokes
                                        .add([details.localPosition]);
                                  });
                                },
                                onPanUpdate: (details) {
                                  setState(() {
                                    if (_controller
                                        .signatureStrokes.isNotEmpty) {
                                      _controller.signatureStrokes.last
                                          .add(details.localPosition);
                                    }
                                  });
                                },
                                child: CustomPaint(
                                  painter: _FigmaSignaturePainter(
                                    _controller.signatureStrokes,
                                  ),
                                  size: Size.infinite,
                                ),
                              ),
                              Positioned(
                                bottom: 8,
                                left: 0,
                                right: 0,
                                child: Center(
                                  child: Text(
                                    _controller.signatureStrokes.isEmpty
                                        ? 'Sign within the border'
                                        : 'Digitally verified signature',
                                    style: TextStyle(
                                      color: _controller
                                              .signatureStrokes.isEmpty
                                          ? const Color(0xFF94A3B8)
                                          : AppColors.brandGreenDark
                                              .withValues(alpha: 0.5),
                                      fontSize: 11.0,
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

              AppSpacing.h24,

              // 7. ACTION BUTTON: ACCEPT & COMPLETE SIGN
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _controller.acceptAndSignAgreement,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brandGreenDark,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                    ),
                    child: const Text(
                      'Accept & Complete Sign',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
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
      ),
    );
  }

  Widget _buildTermItem({
    required String number,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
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
                fontSize: 11.5,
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
              const SizedBox(height: 2),
              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFF475569),
                  fontSize: 11.5,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FigmaSignaturePainter extends CustomPainter {
  final List<List<Offset>> strokes;
  _FigmaSignaturePainter(this.strokes);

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
  bool shouldRepaint(covariant _FigmaSignaturePainter oldDelegate) => true;
}
