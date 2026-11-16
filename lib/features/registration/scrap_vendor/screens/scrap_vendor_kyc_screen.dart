import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';

/// KYC & Infrastructure Screen for Scrap Vendor (Image 2).
/// Contains pre-filled dummy data for instant testing.
class ScrapVendorKycScreen extends StatefulWidget {
  const ScrapVendorKycScreen({super.key});

  @override
  State<ScrapVendorKycScreen> createState() => _ScrapVendorKycScreenState();
}

class _ScrapVendorKycScreenState extends State<ScrapVendorKycScreen> {
  final ScrollController _scrollController = ScrollController();

  // Pre-filled dummy data controllers
  final TextEditingController _firmNameController =
      TextEditingController(text: 'GreenEarth Scrap Traders');
  final TextEditingController _addressController =
      TextEditingController(text: 'Plot 42, MIDC Industrial Area, Andheri East');
  final TextEditingController _godownAreaController =
      TextEditingController(text: '1200');

  final TextEditingController _accountNumberController =
      TextEditingController(text: '987654321098');
  final TextEditingController _bankNameController =
      TextEditingController(text: 'HDFC Bank Ltd.');
  final TextEditingController _ifscController =
      TextEditingController(text: 'HDFC0001234');
  final TextEditingController _beneficiaryController =
      TextEditingController(text: 'GreenEarth Scrap Traders');

  String _selectedVehicle = 'Tata Ace / Mini Truck (1.5 Ton)';
  String _selectedEquipment = 'Govt Calibrated Digital Scale (500 Kg)';

  bool _isSectionAExpanded = true;
  bool _isSectionBExpanded = true;
  bool _isSectionCExpanded = false;
  bool _isSectionDExpanded = false;

  final List<String> _vehicleOptions = [
    'Tata Ace / Mini Truck (1.5 Ton)',
    'Three Wheeler Loader (500 Kg)',
    'Heavy Cargo Truck (5+ Ton)',
    'E-Rickshaw Cargo Pickup',
  ];

  final List<String> _equipmentOptions = [
    'Govt Calibrated Digital Scale (500 Kg)',
    'Heavy Commercial Weighbridge (10+ Ton)',
    'Electronic Platform Scale (1000 Kg)',
    'Dual Beam Mechanical & Digital Scale',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _firmNameController.dispose();
    _addressController.dispose();
    _godownAreaController.dispose();
    _accountNumberController.dispose();
    _bankNameController.dispose();
    _ifscController.dispose();
    _beneficiaryController.dispose();
    super.dispose();
  }

  void _onProceed() {
    Get.toNamed(AppRoutes.scrapVendorUploads);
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

                  // Phase 1 Approved Green Card Banner
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 14.0,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.brandGreenDark,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x121B5E39),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE5A93C),
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.check_circle_outline,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                          AppSpacing.w12,
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Phase 1 Approved',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Please complete your permanent onboarding form below.',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 11.5,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // SECTION A: BUSINESS PROFILE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionWrapper(
                      title: 'Section A: Business Profile',
                      icon: Icons.storefront_outlined,
                      isExpanded: _isSectionAExpanded,
                      onToggle: () {
                        setState(() {
                          _isSectionAExpanded = !_isSectionAExpanded;
                        });
                      },
                      children: [
                        _buildFieldLabel('Firm Name'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _firmNameController,
                          hint: 'Enter Firm Name',
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Address/Area'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _addressController,
                          hint: 'Full Address',
                          maxLines: 2,
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Pincode (Locked)'),
                        AppSpacing.h6,
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14.0,
                            vertical: 13.0,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.lock_outline_rounded,
                                size: 18,
                                color: Color(0xFF64748B),
                              ),
                              SizedBox(width: 10),
                              Text(
                                '110001 - Approved',
                                style: TextStyle(
                                  color: Color(0xFF334155),
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Spacer(),
                              Icon(
                                Icons.verified_rounded,
                                size: 18,
                                color: AppColors.brandGreenDark,
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h14,

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildFieldLabel('Godown Area (Sq. Ft.)'),
                                  AppSpacing.h6,
                                  _buildTextInput(
                                    controller: _godownAreaController,
                                    hint: 'e.g. 500',
                                    keyboardType: TextInputType.number,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Vehicle Details'),
                        AppSpacing.h6,
                        _buildDropdown(
                          value: _selectedVehicle,
                          options: _vehicleOptions,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedVehicle = val);
                            }
                          },
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Weighing Equipment'),
                        AppSpacing.h6,
                        _buildDropdown(
                          value: _selectedEquipment,
                          options: _equipmentOptions,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedEquipment = val);
                            }
                          },
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // SECTION B: BANK DETAILS FOR PAYOUTS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionWrapper(
                      title: 'Section B: Bank Details for Payouts',
                      icon: Icons.account_balance_outlined,
                      isExpanded: _isSectionBExpanded,
                      onToggle: () {
                        setState(() {
                          _isSectionBExpanded = !_isSectionBExpanded;
                        });
                      },
                      children: [
                        _buildFieldLabel('Account Number'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _accountNumberController,
                          hint: 'Enter Bank Account Number',
                          keyboardType: TextInputType.number,
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Bank Name'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _bankNameController,
                          hint: 'e.g. HDFC Bank Ltd.',
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('IFSC Code'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _ifscController,
                          hint: 'e.g. HDFC0001234',
                          textCapitalization: TextCapitalization.characters,
                        ),

                        AppSpacing.h14,

                        _buildFieldLabel('Beneficiary Full Name'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _beneficiaryController,
                          hint: 'Beneficiary Name as per Passbook',
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // SECTION C: REQUIRED DOCUMENTS UPLOAD (Accordion header)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionWrapper(
                      title: 'Section C: Required Documents Upload',
                      icon: Icons.upload_file_outlined,
                      isExpanded: _isSectionCExpanded,
                      onToggle: () {
                        setState(() {
                          _isSectionCExpanded = !_isSectionCExpanded;
                        });
                      },
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F8F5),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                color: AppColors.brandGreenDark,
                                size: 18,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '7 Mandatory verification documents prepared. Tap button below to review/replace uploads.',
                                  style: TextStyle(
                                    color: Color(0xFF1E3A2F),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // SECTION D: COMPLIANCE & DEPOSIT
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionWrapper(
                      title: 'Section D: Compliance & Deposit',
                      icon: Icons.shield_outlined,
                      isExpanded: _isSectionDExpanded,
                      onToggle: () {
                        setState(() {
                          _isSectionDExpanded = !_isSectionDExpanded;
                        });
                      },
                      children: [
                        const Text(
                          'Franchise partners must maintain a refundable security deposit of ₹10,000 for territory exclusivity and platform order dispatch.',
                          style: TextStyle(
                            color: Color(0xFF475569),
                            fontSize: 12.5,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h24,

                  // ACTION BUTTON: PAY DEPOSIT & SUBMIT KYC →
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _onProceed,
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
                              'PAY DEPOSIT & SUBMIT KYC',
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
            RegistrationHeaderBar(
              title: 'KYC & Infrastructure',
              showBack: true,
              rightWidget: IconButton(
                icon: const Icon(
                  Icons.help_outline_rounded,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: () {
                  Get.snackbar(
                    'Help & Info',
                    'Permanent KYC requires basic business verification, yard info, and equipment calibration.',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: AppColors.brandGreenDark,
                    colorText: Colors.white,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionWrapper({
    required String title,
    required IconData icon,
    required bool isExpanded,
    required VoidCallback onToggle,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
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
        children: [
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(16.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 14.0,
              ),
              child: Row(
                children: [
                  Icon(icon, size: 20, color: AppColors.authTitleGold),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.authTitleGold,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: const Color(0xFF64748B),
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: children,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF334155),
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildTextInput({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        maxLines: maxLines,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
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
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12.0),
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
                  fontWeight: FontWeight.w600,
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
