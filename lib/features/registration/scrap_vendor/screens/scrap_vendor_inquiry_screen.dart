// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../controllers/scrap_vendor_controller.dart';
import '../widgets/scrap_header_bar.dart';

/// Screen 2 & 3 in Figma: Phase 1 - Territory Check & Franchise Initial Inquiry.
///
/// Features:
/// - Curved Green MetKart Header Bar
/// - STEP 1 OF 2 progress indicator with Phase 1 circular badge (50%)
/// - Full Name input
/// - Mobile Number with +91 prefix & 'Notify via WhatsApp' checkbox
/// - Pincode verification field with location pin icon
/// - Godown / Storage Space dropdown
/// - Warehouse Yard photo banner with MetKart tagline overlay
/// - Important Note card for WhatsApp OTP verification
/// - 'Proceed to Digital Agreement ->' CTA button
class ScrapVendorInquiryScreen extends StatefulWidget {
  const ScrapVendorInquiryScreen({super.key});

  @override
  State<ScrapVendorInquiryScreen> createState() =>
      _ScrapVendorInquiryScreenState();
}

class _ScrapVendorInquiryScreenState extends State<ScrapVendorInquiryScreen> {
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. CURVED GREEN METKART HEADER BAR (Matching Figma)
              const ScrapHeaderBar(showBack: true),

              AppSpacing.h16,

              // 2. STEP 1 OF 2 & PHASE 1 - TERRITORY CHECK BADGE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Text(
                          '— STEP 1 OF 2',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                    AppSpacing.h6,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Phase 1 - Territory Check',
                          style: TextStyle(
                            color: AppColors.authTitleGold,
                            fontSize: 18.0,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                          ),
                        ),
                        // Circular 50% Indicator
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.authTitleGold,
                              width: 1.6,
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              '50%',
                              style: TextStyle(
                                color: Color(0xFFB45309),
                                fontSize: 10.0,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              AppSpacing.h16,

              // 3. MAIN FORM CONTAINER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22.0),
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
                      // Field 1: Full Name
                      _buildFieldLabel('Full Name'),
                      AppSpacing.h6,
                      _buildTextInput(
                        controller: _controller.inquiryFullNameController,
                        hint: 'Enter your full name',
                      ),

                      AppSpacing.h14,

                      // Field 2: Mobile Number (+91)
                      _buildFieldLabel('Mobile Number'),
                      AppSpacing.h6,
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14.0,
                              vertical: 13.0,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(10.0),
                              border: Border.all(
                                  color: const Color(0xFFE2E8F0)),
                            ),
                            child: const Text(
                              '+91',
                              style: TextStyle(
                                color: Color(0xFF1E293B),
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          AppSpacing.w8,
                          Expanded(
                            child: _buildTextInput(
                              controller: _controller.inquiryPhoneController,
                              hint: 'Enter 10-digit number',
                              keyboardType: TextInputType.phone,
                            ),
                          ),
                        ],
                      ),

                      AppSpacing.h6,

                      // Checkbox: Notify via WhatsApp
                      Obx(() => Row(
                            children: [
                              SizedBox(
                                width: 22,
                                height: 22,
                                child: Checkbox(
                                  value: _controller.notifyViaWhatsApp.value,
                                  activeColor: AppColors.brandGreenDark,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                  onChanged: (val) {
                                    _controller.notifyViaWhatsApp.value =
                                        val ?? true;
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.chat_bubble_outline_rounded,
                                size: 15,
                                color: AppColors.brandGreenDark,
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'Notify via WhatsApp',
                                style: TextStyle(
                                  color: Color(0xFF334155),
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          )),

                      AppSpacing.h14,

                      // Field 3: Pincode with Location Icon
                      _buildFieldLabel('Pincode'),
                      AppSpacing.h6,
                      _buildTextInput(
                        controller: _controller.inquiryPincodeController,
                        hint: 'e.g. 400001',
                        keyboardType: TextInputType.number,
                        prefixIcon: const Icon(
                          Icons.location_on_outlined,
                          size: 18,
                          color: AppColors.brandGreenDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'We need this to verify franchise availability.',
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 11.0,
                        ),
                      ),

                      AppSpacing.h14,

                      // Field 4: Godown / Storage Space Available
                      _buildFieldLabel('Godown / Storage Space Available'),
                      AppSpacing.h6,
                      Obx(() => _buildDropdown(
                            value: _controller.selectedGodownSize.value,
                            options: _controller.godownSizeOptions,
                            onChanged: (val) {
                              if (val != null) {
                                _controller.selectedGodownSize.value = val;
                              }
                            },
                          )),
                    ],
                  ),
                ),
              ),

              AppSpacing.h16,

              // 4. WAREHOUSE PHOTO BANNER (Matching Figma Screen 3)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  width: double.infinity,
                  height: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18.0),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0C000000),
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18.0),
                    child: Stack(
                      children: [
                        // Background Warehouse Image
                        Positioned.fill(
                          child: Image.asset(
                            'assets/splash/splash_warehouse.png',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              color: const Color(0xFF1E293B),
                              child: const Center(
                                child: Icon(
                                  Icons.warehouse_rounded,
                                  size: 60,
                                  color: Colors.white24,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Bottom Green Text Overlay Banner
                        Positioned(
                          left: 12,
                          right: 12,
                          bottom: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 8.0,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.brandGreenDark
                                  .withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: const Text(
                              'Join a network delivering premium organic quality to urban neighborhoods',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.0,
                                fontWeight: FontWeight.w700,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              AppSpacing.h16,

              // 5. IMPORTANT NOTE CARD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F8F5),
                    borderRadius: BorderRadius.circular(14.0),
                    border: Border.all(color: const Color(0xFFD1E7DD)),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: AppColors.brandGreenDark,
                        size: 18,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Important Note',
                              style: TextStyle(
                                color: AppColors.brandGreenDark,
                                fontSize: 12.0,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Ensure the mobile number provided is linked to your WhatsApp. We use it for swift OTP verification and on-layer machine updates.',
                              style: TextStyle(
                                color: Color(0xFF1E3A2F),
                                fontSize: 11.0,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              AppSpacing.h24,

              // 6. ACTION BUTTON: PROCEED TO DIGITAL AGREEMENT ->
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _controller.proceedToDigitalAgreement,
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
                          'Proceed to Digital Agreement',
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
      ),
    );
  }

  // --- Helpers ---

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF334155),
        fontSize: 12.0,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildTextInput({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    Widget? prefixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.0,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: prefixIcon,
          hintStyle: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 13.0,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: options.contains(value) ? value : options.first,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF64748B),
          ),
          items: options.map((opt) {
            return DropdownMenuItem<String>(
              value: opt,
              child: Text(
                opt,
                style: const TextStyle(
                  color: Color(0xFF1E293B),
                  fontSize: 13.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
