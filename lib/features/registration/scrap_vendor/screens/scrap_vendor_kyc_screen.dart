// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../controllers/scrap_vendor_controller.dart';

/// Screen for Scrap Vendor Permanent KYC & Infrastructure Onboarding Form.
/// Connected directly to [ScrapVendorController] with all mandatory backend fields
/// and multipart file upload pickers.
class ScrapVendorKycScreen extends StatefulWidget {
  const ScrapVendorKycScreen({super.key});

  @override
  State<ScrapVendorKycScreen> createState() => _ScrapVendorKycScreenState();
}

class _ScrapVendorKycScreenState extends State<ScrapVendorKycScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ScrapVendorController _c;

  @override
  void initState() {
    super.initState();
    _c = ScrapVendorController.ensure();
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
            // 1. SCROLLABLE CONTENT BODY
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
                            width: 34,
                            height: 34,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE5A93C),
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.check_circle_outline,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                          AppSpacing.w12,
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Phase 1 Territory Approved',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Complete your business KYC & upload documents below to activate your vendor account.',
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

                  // ===========================================================
                  // SECTION A: BUSINESS & SCRAP CATEGORIES PROFILE
                  // ===========================================================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() => _buildSectionWrapper(
                          title: 'Section A: Business & Scrap Profile',
                          icon: Icons.storefront_outlined,
                          isExpanded: _c.isSectionAExpanded.value,
                          onToggle: _c.toggleSectionA,
                          children: [
                            // 1. Business Name (Firm Name)
                            _buildFieldLabel('Scrap Business / Firm Name *'),
                            AppSpacing.h6,
                            _buildTextInput(
                              controller: _c.businessNameController,
                              hint: 'e.g. GreenEarth Scrap Traders',
                            ),

                            AppSpacing.h14,

                            // 2. Scrap Categories (Multi-Select Chips)
                            _buildFieldLabel('Scrap Categories Handled *'),
                            AppSpacing.h6,
                            Wrap(
                              spacing: 8.0,
                              runSpacing: 8.0,
                              children: ScrapVendorController
                                  .defaultScrapCategories
                                  .map((cat) {
                                final isSelected =
                                    _c.selectedScrapCategories.contains(cat);
                                return FilterChip(
                                  selected: isSelected,
                                  label: Text(
                                    cat,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : const Color(0xFF334155),
                                      fontSize: 12.0,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                  ),
                                  selectedColor: AppColors.brandGreenDark,
                                  backgroundColor: const Color(0xFFF1F5F9),
                                  checkmarkColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                    side: BorderSide(
                                      color: isSelected
                                          ? AppColors.brandGreenDark
                                          : const Color(0xFFCBD5E1),
                                    ),
                                  ),
                                  onSelected: (_) =>
                                      _c.toggleScrapCategory(cat),
                                );
                              }).toList(),
                            ),

                            AppSpacing.h14,

                            // 3. Pickup Available Toggle
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Doorstep Scrap Pickup Facility',
                                      style: TextStyle(
                                        color: Color(0xFF1E293B),
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Available for customer/industrial pickups',
                                      style: TextStyle(
                                        color: Color(0xFF64748B),
                                        fontSize: 11.5,
                                      ),
                                    ),
                                  ],
                                ),
                                Switch(
                                  value: _c.pickupAvailable.value,
                                  activeThumbColor: AppColors.brandGreenDark,
                  onChanged: (val) =>
                                      _c.pickupAvailable.value = val,
                                ),
                              ],
                            ),

                            AppSpacing.h14,

                            // 4. Location Area & City
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Yard / Office Area *'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller: _c.areaController,
                                        hint: 'e.g. Andheri East',
                                      ),
                                    ],
                                  ),
                                ),
                                AppSpacing.w12,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('City *'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller: _c.cityController,
                                        hint: 'e.g. Mumbai',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            AppSpacing.h14,

                            // 5. Pincode & Godown Size
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Pincode *'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller: _c.inquiryPincodeController,
                                        hint: '400093',
                                        keyboardType: TextInputType.number,
                                      ),
                                    ],
                                  ),
                                ),
                                AppSpacing.w12,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Godown (Sq. Ft.)'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller: _c.kycGodownAreaController,
                                        hint: '1200',
                                        keyboardType: TextInputType.number,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )),
                  ),

                  AppSpacing.h16,

                  // ===========================================================
                  // SECTION B: OWNER IDENTITY, PAN & TAX DOCUMENTS
                  // ===========================================================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() => _buildSectionWrapper(
                          title: 'Section B: Identity & Tax Verification',
                          icon: Icons.badge_outlined,
                          isExpanded: _c.isSectionBExpanded.value,
                          onToggle: _c.toggleSectionB,
                          children: [
                            // 1. PAN Number & Full Name
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('PAN Number *'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller: _c.panNumberController,
                                        hint: 'ABCDE1234F',
                                        textCapitalization:
                                            TextCapitalization.characters,
                                      ),
                                    ],
                                  ),
                                ),
                                AppSpacing.w12,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Name as on PAN *'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller: _c.panFullNameController,
                                        hint: 'Ramesh Kumar',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            AppSpacing.h12,

                            // PAN Card File Upload Slot
                            _buildUploadCard(
                              title: 'PAN Card Document *',
                              fileName: _c.panCardFileName.value,
                              hasCustomFile: _c.panCardPath.value != null,
                              onPick: _c.pickPanCard,
                            ),

                            AppSpacing.h14,

                            // 2. Aadhaar Details & File Upload
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Aadhaar Number *'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller: _c.aadhaarNumberController,
                                        hint: '5678 9012 3456',
                                        keyboardType: TextInputType.number,
                                      ),
                                    ],
                                  ),
                                ),
                                AppSpacing.w12,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Name on Aadhaar *'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller:
                                            _c.aadhaarFullNameController,
                                        hint: 'Ramesh Kumar',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            AppSpacing.h12,

                            // Aadhaar Card File Upload Slot
                            _buildUploadCard(
                              title: 'Aadhaar Card (Front & Back) *',
                              fileName: _c.aadhaarCardFileName.value,
                              hasCustomFile: _c.aadhaarCardPath.value != null,
                              onPick: _c.pickAadhaarCard,
                            ),

                            AppSpacing.h14,

                            // 3. GST Registration Toggle
                            Container(
                              padding: const EdgeInsets.all(12.0),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(12.0),
                                border:
                                    Border.all(color: const Color(0xFFE2E8F0)),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Is GST Registered?',
                                        style: TextStyle(
                                          color: Color(0xFF1E293B),
                                          fontSize: 13.0,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Toggle Yes if you have a GSTIN',
                                        style: TextStyle(
                                          color: Color(0xFF64748B),
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Switch(
                                    value: _c.gstRegistered.value,
                                    activeThumbColor: AppColors.brandGreenDark,
                  onChanged: (val) =>
                                        _c.gstRegistered.value = val,
                                  ),
                                ],
                              ),
                            ),

                            AppSpacing.h12,

                            if (_c.gstRegistered.value) ...[
                              _buildFieldLabel('GSTIN Number *'),
                              AppSpacing.h6,
                              _buildTextInput(
                                controller: _c.gstNumberController,
                                hint: '27AABCM9876Q1Z5',
                                textCapitalization:
                                    TextCapitalization.characters,
                              ),
                              AppSpacing.h12,
                              _buildUploadCard(
                                title: 'GST Registration Certificate',
                                fileName: _c.gstCertificateFileName.value,
                                hasCustomFile:
                                    _c.gstCertificatePath.value != null,
                                onPick: _c.pickGstCertificate,
                              ),
                            ] else ...[
                              _buildFieldLabel(
                                'Municipal Trade License / Permit Number *',
                              ),
                              AppSpacing.h6,
                              _buildTextInput(
                                controller: _c.tradeLicenseNumberController,
                                hint: 'e.g. TL-MH-2024-8891',
                              ),
                              AppSpacing.h12,
                              _buildUploadCard(
                                title:
                                    'Trade License / Yard Permit Document *',
                                fileName: _c.tradeLicenseFileName.value,
                                hasCustomFile:
                                    _c.tradeLicensePath.value != null,
                                onPick: _c.pickTradeLicense,
                              ),
                            ],
                          ],
                        )),
                  ),

                  AppSpacing.h16,

                  // ===========================================================
                  // SECTION C: YARD INFRASTRUCTURE & STOREFRONT PHOTOS
                  // ===========================================================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() => _buildSectionWrapper(
                          title: 'Section C: Facility & Yard Photos',
                          icon: Icons.camera_alt_outlined,
                          isExpanded: _c.isSectionCExpanded.value,
                          onToggle: _c.toggleSectionC,
                          children: [
                            const Text(
                              'Upload storefront or godown yard photos for physical verification.',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 12.0,
                              ),
                            ),
                            AppSpacing.h12,
                            _buildUploadCard(
                              title: 'Storefront / Scrap Yard Photo *',
                              fileName: _c.storefrontPhotosFileName.value,
                              hasCustomFile:
                                  _c.storefrontPhotosPath.value != null,
                              onPick: _c.pickStorefrontPhotos,
                              onCamera: _c.captureStorefrontCamera,
                            ),
                            AppSpacing.h14,
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Commercial Vehicle'),
                                      AppSpacing.h6,
                                      _buildDropdown(
                                        value: _c.selectedVehicle.value,
                                        options: _c.vehicleOptions,
                                        onChanged: (val) {
                                          if (val != null) {
                                            _c.selectedVehicle.value = val;
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                AppSpacing.w12,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Weighing Scale'),
                                      AppSpacing.h6,
                                      _buildDropdown(
                                        value: _c.selectedEquipment.value,
                                        options: _c.equipmentOptions,
                                        onChanged: (val) {
                                          if (val != null) {
                                            _c.selectedEquipment.value = val;
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )),
                  ),

                  AppSpacing.h16,

                  // ===========================================================
                  // SECTION D: BANK DETAILS FOR DIRECT PAYOUTS
                  // ===========================================================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() => _buildSectionWrapper(
                          title: 'Section D: Payout Bank Account',
                          icon: Icons.account_balance_outlined,
                          isExpanded: _c.isSectionDExpanded.value,
                          onToggle: _c.toggleSectionD,
                          children: [
                            _buildFieldLabel('Bank Account Number *'),
                            AppSpacing.h6,
                            _buildTextInput(
                              controller: _c.bankAccountNumberController,
                              hint: 'Enter account number',
                              keyboardType: TextInputType.number,
                            ),
                            AppSpacing.h14,
                            _buildFieldLabel('Confirm Bank Account Number *'),
                            AppSpacing.h6,
                            _buildTextInput(
                              controller: _c.bankAccountNumberConfirmController,
                              hint: 'Re-enter account number',
                              keyboardType: TextInputType.number,
                            ),
                            AppSpacing.h14,
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('IFSC Code *'),
                                      AppSpacing.h6,
                                      _buildTextInput(
                                        controller: _c.ifscCodeController,
                                        hint: 'HDFC0001234',
                                        textCapitalization:
                                            TextCapitalization.characters,
                                      ),
                                    ],
                                  ),
                                ),
                                AppSpacing.w12,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildFieldLabel('Account Type *'),
                                      AppSpacing.h6,
                                      _buildDropdown(
                                        value: _c.accountType.value,
                                        options: _c.accountTypeOptions,
                                        onChanged: (val) {
                                          if (val != null) {
                                            _c.accountType.value = val;
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            AppSpacing.h14,
                            _buildFieldLabel('Bank Name & Branch'),
                            AppSpacing.h6,
                            _buildTextInput(
                              controller: _c.bankNameController,
                              hint: 'e.g. HDFC Bank Ltd, Andheri East',
                            ),
                          ],
                        )),
                  ),

                  AppSpacing.h16,

                  // ===========================================================
                  // STATUTORY DECLARATION & SUBMIT APPLICATION
                  // ===========================================================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        children: [
                          Obx(() => Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: Checkbox(
                                      value: _c.agreedToTerms.value,
                                      activeColor: AppColors.brandGreenDark,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                      ),
                                      onChanged: (val) {
                                        _c.agreedToTerms.value = val ?? true;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  const Expanded(
                                    child: Text(
                                      'I hereby declare that all provided firm details, legal KYC documents and bank account information are accurate and authentic.',
                                      style: TextStyle(
                                        color: Color(0xFF334155),
                                        fontSize: 12.0,
                                        height: 1.4,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                          AppSpacing.h16,
                          // SUBMIT BUTTON
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: Obx(() {
                              final isBusy = _c.isSubmitting.value;

                              return ElevatedButton(
                                onPressed: isBusy
                                    ? null
                                    : () {
                                        _c.submitScrapOnboarding();
                                      },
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.cloud_upload_outlined,
                                            size: 20,
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            'SUBMIT ONBOARDING APPLICATION',
                                            style: TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: 0.3,
                                            ),
                                          ),
                                        ],
                                      ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. FIXED TOP COMPACT REGISTRATION HEADER BAR
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: RegistrationHeaderBar(
                title: 'Scrap Vendor KYC',
                showBack: true,
                currentStep: 5,
                totalSteps: 5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // REUSABLE UI BUILDERS
  // ===========================================================================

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
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(18.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 14.0,
              ),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F8F5),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Icon(icon, color: AppColors.brandGreenDark, size: 19),
                  ),
                  AppSpacing.w10,
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 14.0,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: const Color(0xFF64748B),
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            const Divider(height: 1, color: Color(0xFFF1F5F9)),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: children,
              ),
            ),
          ],
        ],
      ),
    );
  }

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
    TextCapitalization textCapitalization = TextCapitalization.none,
    int maxLines = 1,
  }) {
    return TextFormField(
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
          fontWeight: FontWeight.w400,
        ),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14.0,
          vertical: 12.0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide:
              const BorderSide(color: AppColors.brandGreenDark, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    final effectiveValue = options.contains(value) ? value : options.first;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: effectiveValue,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF64748B),
          ),
          items: options
              .map((opt) => DropdownMenuItem(
                    value: opt,
                    child: Text(
                      opt,
                      style: const TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 13.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildUploadCard({
    required String title,
    required String fileName,
    required bool hasCustomFile,
    required VoidCallback onPick,
    VoidCallback? onCamera,
  }) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: hasCustomFile
              ? AppColors.brandGreenDark
              : const Color(0xFFE2E8F0),
          width: hasCustomFile ? 1.4 : 1.0,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: hasCustomFile
                  ? const Color(0xFFDCFCE7)
                  : const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Icon(
              hasCustomFile ? Icons.check_circle_rounded : Icons.description_outlined,
              color: hasCustomFile
                  ? AppColors.brandGreenDark
                  : const Color(0xFF64748B),
              size: 20,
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
                    color: Color(0xFF1E293B),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: hasCustomFile
                        ? AppColors.brandGreenDark
                        : const Color(0xFF64748B),
                    fontSize: 11.0,
                    fontWeight:
                        hasCustomFile ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          if (onCamera != null) ...[
            IconButton(
              icon: const Icon(
                Icons.camera_alt_outlined,
                color: AppColors.brandGreenDark,
                size: 20,
              ),
              onPressed: onCamera,
              tooltip: 'Camera',
            ),
          ],
          TextButton.icon(
            onPressed: onPick,
            icon: const Icon(Icons.file_upload_outlined, size: 16),
            label: Text(
              hasCustomFile ? 'Change' : 'Pick File',
              style: const TextStyle(fontSize: 12.0, fontWeight: FontWeight.w700),
            ),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.brandGreenDark,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
          ),
        ],
      ),
    );
  }
}
