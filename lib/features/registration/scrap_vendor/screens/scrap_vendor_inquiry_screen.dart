import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

/// Screen for Scrap Vendor Franchise Initial Inquiry & Territory Check (Step 1 of 2).
///
/// Collects:
/// - Applicant full name
/// - Mobile number with +91 country code
/// - Email address
/// - Proposed franchise pincode / area
/// - City & State
/// - Current business type
/// - Godown / storage space availability (YES / NO)
/// - Estimated security deposit readiness
///
/// Features standard RegistrationHeaderBar with 'Step 1 of 2' and dynamic progress line.
class ScrapVendorInquiryScreen extends StatefulWidget {
  const ScrapVendorInquiryScreen({super.key});

  @override
  State<ScrapVendorInquiryScreen> createState() =>
      _ScrapVendorInquiryScreenState();
}

class _ScrapVendorInquiryScreenState extends State<ScrapVendorInquiryScreen> {
  final ScrollController _scrollController = ScrollController();

  final TextEditingController _fullNameController =
      TextEditingController(text: 'Ramesh Kumar');
  final TextEditingController _phoneController =
      TextEditingController(text: '9876543210');
  final TextEditingController _emailController =
      TextEditingController(text: 'ramesh@example.com');
  final TextEditingController _pincodeController =
      TextEditingController(text: '400001 - Andheri West');
  final TextEditingController _cityStateController =
      TextEditingController(text: 'Mumbai, Maharashtra');

  String _selectedBusinessType = 'Scrap Merchant / Yard Owner';
  bool _hasGodownSpace = true;
  String _selectedDepositReadiness = 'Ready immediately (₹10,000)';

  final List<String> _businessTypeOptions = [
    'Scrap Merchant / Yard Owner',
    'Waste Collector / Kabaddi Business',
    'Logistics / Transport Provider',
    'Independent Trader / Dealer',
    'New Entrepreneur',
    'Other Business',
  ];

  final List<String> _depositReadinessOptions = [
    'Ready immediately (₹10,000)',
    'Ready in 1-2 weeks (₹5,000 - ₹10,000)',
    'Require financing / installment plan',
    'Need more details',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _pincodeController.dispose();
    _cityStateController.dispose();
    super.dispose();
  }

  void _onProceedToAgreement() {
    if (_fullNameController.text.trim().isEmpty) {
      Get.snackbar(
        'Required Field Missing',
        'Please enter applicant full name',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (_phoneController.text.trim().isEmpty) {
      Get.snackbar(
        'Required Field Missing',
        'Please enter 10-digit mobile number',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (_pincodeController.text.trim().isEmpty) {
      Get.snackbar(
        'Required Field Missing',
        'Please enter proposed franchise pincode / area',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Navigate to Scrap Vendor Digital Agreement screen
    Get.toNamed(AppRoutes.scrapVendorAgreement);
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Step Progress Line on the screen (Step 3 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 3,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= MAIN FORM CARD =================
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
                            color: Color(0x08000000),
                            blurRadius: 10,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Card Title in Gold
                          const Text(
                            'Submit Initial Inquiry',
                            style: TextStyle(
                              color: AppColors.authTitleGold,
                              fontSize: 18.0,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.2,
                            ),
                          ),
                          AppSpacing.h4,
                          const Text(
                            'Check Pincode availability for your MetKart Scrap Franchise.',
                            style: TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 12.0,
                              height: 1.35,
                            ),
                          ),

                          AppSpacing.h16,

                          // Field 1: Applicant Full Name*
                          _buildFieldLabel('Applicant Full Name*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _fullNameController,
                            hint: 'e.g. Ramesh Kumar',
                          ),

                          AppSpacing.h14,

                          // Field 2: Mobile Number* with +91 prefix
                          _buildFieldLabel('Mobile Number*'),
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
                                  controller: _phoneController,
                                  hint: '9876543210',
                                  keyboardType: TextInputType.phone,
                                ),
                              ),
                            ],
                          ),

                          AppSpacing.h14,

                          // Field 3: Email Address*
                          _buildFieldLabel('Email Address*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _emailController,
                            hint: 'ramesh@example.com',
                            keyboardType: TextInputType.emailAddress,
                          ),

                          AppSpacing.h14,

                          // Field 4: Proposed Franchise Pincode / Area*
                          _buildFieldLabel('Proposed Franchise Pincode / Area*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _pincodeController,
                            hint: 'e.g. 400001 or Andheri West',
                          ),

                          AppSpacing.h14,

                          // Field 5: City & State*
                          _buildFieldLabel('City & State*'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _cityStateController,
                            hint: 'e.g. Mumbai, Maharashtra',
                          ),

                          AppSpacing.h14,

                          // Field 6: Current Business Type*
                          _buildFieldLabel('Current Business Type*'),
                          AppSpacing.h6,
                          _buildDropdown(
                            value: _selectedBusinessType,
                            options: _businessTypeOptions,
                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  _selectedBusinessType = val;
                                });
                              }
                            },
                          ),

                          AppSpacing.h16,

                          // Field 7: Do you have a Godown/Storage Space?*
                          _buildFieldLabel(
                              'Do you have a Godown/Storage Space?*'),
                          AppSpacing.h8,
                          Row(
                            children: [
                              Expanded(
                                child: _buildChoiceButton(
                                  title: 'YES',
                                  icon: Icons.check_circle_outline_rounded,
                                  isSelected: _hasGodownSpace,
                                  onTap: () {
                                    setState(() {
                                      _hasGodownSpace = true;
                                    });
                                  },
                                ),
                              ),
                              AppSpacing.w12,
                              Expanded(
                                child: _buildChoiceButton(
                                  title: 'NO',
                                  icon: Icons.cancel_outlined,
                                  isSelected: !_hasGodownSpace,
                                  onTap: () {
                                    setState(() {
                                      _hasGodownSpace = false;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),

                          AppSpacing.h16,

                          // Field 8: Estimated Security Deposit Readiness*
                          _buildFieldLabel(
                              'Estimated Security Deposit Readiness (₹5,000 - ₹10,000)*'),
                          AppSpacing.h6,
                          _buildDropdown(
                            value: _selectedDepositReadiness,
                            options: _depositReadinessOptions,
                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  _selectedDepositReadiness = val;
                                });
                              }
                            },
                          ),

                          AppSpacing.h20,

                          // Action Button: Proceed to Agreement
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _onProceedToAgreement,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.brandGreenDark,
                                foregroundColor: Colors.white,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                              child: const Text(
                                'Proceed to Agreement',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.3,
                                ),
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

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 3 of 5)
            const RegistrationHeaderBar(
              title: 'Territory Check',
              currentStep: 3,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Builders ---

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.brandGreenDark,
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
          value: value,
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

  Widget _buildChoiceButton({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F5E9) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE2E8F0),
            width: isSelected ? 1.4 : 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected
                  ? AppColors.brandGreenDark
                  : const Color(0xFF64748B),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: isSelected
                    ? AppColors.brandGreenDark
                    : const Color(0xFF64748B),
                fontSize: 12.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
