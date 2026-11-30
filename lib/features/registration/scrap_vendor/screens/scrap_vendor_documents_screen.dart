// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

/// Screen 5 of Scrap Vendor Registration: Documents, Yard Photos & KYC Verification.
///
/// Features:
/// - Standard RegistrationHeaderBar (Step 5 of 5)
/// - Step 5 progress bar indicator (100%)
/// - Owner PAN Card details & file upload
/// - Aadhaar Card details & KYC upload
/// - Scrap Merchant Permit / State Pollution Control Board (SPCB / PCB NOC) upload
/// - GST Registration details & conditional upload
/// - Scrap Yard & Weighbridge Storage Facility Photos
/// - Bank Account Details with confirm mismatch validation
/// - Mandatory statutory declaration checkbox
/// - Proceed to Scrap Vendor Registration Success screen
class ScrapVendorDocumentsScreen extends StatefulWidget {
  const ScrapVendorDocumentsScreen({super.key});

  @override
  State<ScrapVendorDocumentsScreen> createState() =>
      _ScrapVendorDocumentsScreenState();
}

class _ScrapVendorDocumentsScreenState
    extends State<ScrapVendorDocumentsScreen> {
  final ScrollController _scrollController = ScrollController();

  // --- PAN Controllers ---
  final TextEditingController _panNumberController =
      TextEditingController(text: 'ABCDE1234F');
  final TextEditingController _panOwnerNameController =
      TextEditingController(text: 'Ramesh Kumar');
  final TextEditingController _panDobController =
      TextEditingController(text: '12/04/1988');
  String? _uploadedPanFileName = 'pan_card_ramesh.pdf';

  // --- Aadhaar Controllers ---
  final TextEditingController _aadhaarNumberController =
      TextEditingController(text: '5678 9012 3456');
  final TextEditingController _aadhaarNameController =
      TextEditingController(text: 'Ramesh Kumar');
  final TextEditingController _aadhaarAddressController = TextEditingController(
      text: 'Plot 45, Industrial Scrap Zone, Andheri East, Mumbai - 400069');
  String? _uploadedAadhaarFileName = 'aadhaar_front_back.pdf';

  // --- Scrap Merchant Permit / PCB NOC Controllers ---
  final TextEditingController _permitNumberController =
      TextEditingController(text: 'MPCB/PWM/2024/0981');
  final TextEditingController _issuingBoardController =
      TextEditingController(text: 'Maharashtra Pollution Control Board');
  final TextEditingController _permitValidityController =
      TextEditingController(text: '31/12/2028');
  bool _isHazardousAuthorized = true;
  String? _uploadedPermitFileName = 'spcb_scrap_permit_noc.pdf';

  // --- GST Controllers ---
  bool _isGstRegistered = true;
  final TextEditingController _gstNumberController =
      TextEditingController(text: '27AABCM9876Q1Z5');
  final TextEditingController _gstBusinessNameController =
      TextEditingController(text: 'Ramesh Metal & Scrap Traders');
  String? _uploadedGstFileName = 'gst_registration_cert.pdf';

  // --- Yard Photos State ---
  bool _hasYardEntrancePhoto = true;
  bool _hasYardStoragePhoto = true;
  bool _hasWeighbridgePhoto = true;
  bool _hasFireSafetyPhoto = true;

  // --- Bank Controllers ---
  final TextEditingController _accountHolderController =
      TextEditingController(text: 'Ramesh Kumar');
  final TextEditingController _bankNameController =
      TextEditingController(text: 'HDFC Bank');
  final TextEditingController _bankAccountController =
      TextEditingController(text: '50200087654321');
  final TextEditingController _confirmAccountController =
      TextEditingController(text: '50200087654321');
  final TextEditingController _ifscController =
      TextEditingController(text: 'HDFC0001234');
  String _accountType = 'Current Account';
  bool _obscureBankAccount = true;

  // --- Declaration ---
  bool _agreedToDeclaration = true;

  final List<String> _accountTypeOptions = [
    'Current Account',
    'Savings A/C',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _panNumberController.dispose();
    _panOwnerNameController.dispose();
    _panDobController.dispose();
    _aadhaarNumberController.dispose();
    _aadhaarNameController.dispose();
    _aadhaarAddressController.dispose();
    _permitNumberController.dispose();
    _issuingBoardController.dispose();
    _permitValidityController.dispose();
    _gstNumberController.dispose();
    _gstBusinessNameController.dispose();
    _accountHolderController.dispose();
    _bankNameController.dispose();
    _bankAccountController.dispose();
    _confirmAccountController.dispose();
    _ifscController.dispose();
    super.dispose();
  }

  bool get _isAccountMatched =>
      _confirmAccountController.text.isEmpty ||
      _bankAccountController.text == _confirmAccountController.text;

  Future<void> _pickPanDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1988, 4, 12),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.brandGreenDark,
              onPrimary: Colors.white,
              onSurface: Color(0xFF1E293B),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _panDobController.text =
            '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  Future<void> _pickPermitDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2028, 12, 31),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.brandGreenDark,
              onPrimary: Colors.white,
              onSurface: Color(0xFF1E293B),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _permitValidityController.text =
            '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  void _onSubmit() {
    if (_panNumberController.text.trim().isEmpty) {
      Get.snackbar(
        'Required Field Missing',
        'Please enter PAN number',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (_aadhaarNumberController.text.trim().isEmpty) {
      Get.snackbar(
        'Required Field Missing',
        'Please enter Aadhaar card number',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (_permitNumberController.text.trim().isEmpty) {
      Get.snackbar(
        'Required Field Missing',
        'Please enter Scrap Merchant Permit / PCB NOC Number',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (!_isAccountMatched) {
      Get.snackbar(
        'Account Mismatch',
        'Bank account numbers do not match. Please verify.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.errorLight,
        colorText: AppColors.error,
      );
      return;
    }
    if (!_agreedToDeclaration) {
      Get.snackbar(
        'Declaration Required',
        'Please accept the statutory declaration to submit your application.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Navigate to Scrap Vendor Registration Success screen
    Get.toNamed(AppRoutes.scrapVendorSuccess);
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

                  // Step Progress Line on the screen (Step 5 of 5 - 100%)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 5,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h14,

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Enter details & upload valid documents for verification',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 1: PAN CARD =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.credit_card_outlined,
                      title: 'Owner PAN Card',
                      subtitle:
                          'Enter PAN details for identity verification and tax compliance',
                      children: [
                        _buildFieldLabel('PAN NUMBER *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _panNumberController,
                          hint: 'ABCDE1234F',
                          textCapitalization: TextCapitalization.characters,
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('ENTER OWNER NAME *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _panOwnerNameController,
                          hint: 'Enter full name as per PAN',
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel(
                            'ENTER DATE OF BIRTH (DD/MM/YYYY) *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _panDobController,
                          hint: 'DD / MM / YYYY',
                          keyboardType: TextInputType.datetime,
                          suffixIcon: IconButton(
                            icon: const Icon(
                              Icons.calendar_month_outlined,
                              size: 19,
                              color: AppColors.brandGreenDark,
                            ),
                            onPressed: _pickPanDate,
                          ),
                        ),
                        AppSpacing.h14,
                        _buildUploadBox(
                          title: 'Upload PAN Card (Front Image / PDF)',
                          subtitle: _uploadedPanFileName ??
                              'Supports JPG, PNG or PDF (Max 5MB)',
                          isUploaded: _uploadedPanFileName != null,
                          onTap: () {
                            setState(() {
                              _uploadedPanFileName =
                                  _uploadedPanFileName == null
                                      ? 'pan_card_ramesh.pdf'
                                      : null;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 2: AADHAAR CARD =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.badge_outlined,
                      title: 'Aadhaar Card KYC',
                      subtitle:
                          'Primary residential address and identity verification',
                      children: [
                        _buildFieldLabel('AADHAAR NUMBER *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarNumberController,
                          hint: 'XXXX XXXX XXXX',
                          keyboardType: TextInputType.number,
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('NAME AS PER AADHAAR *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarNameController,
                          hint: 'Enter full name',
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('PERMANENT RESIDENTIAL ADDRESS *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarAddressController,
                          hint: 'Enter full address as printed on Aadhaar',
                          maxLines: 2,
                        ),
                        AppSpacing.h14,
                        _buildUploadBox(
                          title: 'Upload Aadhaar Card (Front & Back)',
                          subtitle: _uploadedAadhaarFileName ??
                              'Combined PDF or Front/Back Images',
                          isUploaded: _uploadedAadhaarFileName != null,
                          onTap: () {
                            setState(() {
                              _uploadedAadhaarFileName =
                                  _uploadedAadhaarFileName == null
                                      ? 'aadhaar_front_back.pdf'
                                      : null;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 3: SCRAP PERMIT / PCB NOC =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.fact_check_outlined,
                      title: 'Scrap Merchant Permit & PCB NOC',
                      subtitle:
                          'Municipal trade license or State Pollution Control Board clearance',
                      children: [
                        _buildFieldLabel('PERMIT / LICENSE / NOC NUMBER *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _permitNumberController,
                          hint: 'e.g. SPCB/MH/2024/0981',
                          textCapitalization: TextCapitalization.characters,
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('ISSUING AUTHORITY / BOARD *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _issuingBoardController,
                          hint: 'e.g. State Pollution Control Board / Municipal Corp',
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('PERMIT VALIDITY DATE *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _permitValidityController,
                          hint: 'DD / MM / YYYY',
                          keyboardType: TextInputType.datetime,
                          suffixIcon: IconButton(
                            icon: const Icon(
                              Icons.calendar_month_outlined,
                              size: 19,
                              color: AppColors.brandGreenDark,
                            ),
                            onPressed: _pickPermitDate,
                          ),
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel(
                            'AUTHORIZED FOR HAZARDOUS / E-WASTE SCRAP?'),
                        AppSpacing.h8,
                        Row(
                          children: [
                            _buildRadioOption(
                              title: 'YES',
                              isSelected: _isHazardousAuthorized,
                              onTap: () => setState(
                                  () => _isHazardousAuthorized = true),
                            ),
                            const SizedBox(width: 24),
                            _buildRadioOption(
                              title: 'NO',
                              isSelected: !_isHazardousAuthorized,
                              onTap: () => setState(
                                  () => _isHazardousAuthorized = false),
                            ),
                          ],
                        ),
                        AppSpacing.h14,
                        _buildUploadBox(
                          title: 'Upload Merchant Permit / PCB NOC Document',
                          subtitle: _uploadedPermitFileName ??
                              'Attach PDF or High Quality Photo',
                          isUploaded: _uploadedPermitFileName != null,
                          onTap: () {
                            setState(() {
                              _uploadedPermitFileName =
                                  _uploadedPermitFileName == null
                                      ? 'spcb_scrap_permit_noc.pdf'
                                      : null;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 4: GST REGISTRATION =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.receipt_long_outlined,
                      title: 'GST Registration',
                      subtitle:
                          'Required for commercial invoicing and tax input credits',
                      children: [
                        _buildFieldLabel('ARE YOU GST REGISTERED?'),
                        AppSpacing.h8,
                        Row(
                          children: [
                            _buildRadioOption(
                              title: 'YES',
                              isSelected: _isGstRegistered,
                              onTap: () =>
                                  setState(() => _isGstRegistered = true),
                            ),
                            const SizedBox(width: 24),
                            _buildRadioOption(
                              title: 'NO',
                              isSelected: !_isGstRegistered,
                              onTap: () =>
                                  setState(() => _isGstRegistered = false),
                            ),
                          ],
                        ),
                        if (_isGstRegistered) ...[
                          AppSpacing.h14,
                          _buildFieldLabel('GSTIN NUMBER *'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstNumberController,
                            hint: '22AAAAA0000A1Z5',
                            textCapitalization: TextCapitalization.characters,
                          ),
                          AppSpacing.h12,
                          _buildFieldLabel('REGISTERED BUSINESS / TRADE NAME *'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstBusinessNameController,
                            hint: 'e.g. Ramesh Metal & Scrap Traders',
                          ),
                          AppSpacing.h14,
                          _buildUploadBox(
                            title: 'Upload GST Registration Certificate',
                            subtitle: _uploadedGstFileName ??
                                'Supports PDF or Scanned Certificate',
                            isUploaded: _uploadedGstFileName != null,
                            onTap: () {
                              setState(() {
                                _uploadedGstFileName =
                                    _uploadedGstFileName == null
                                        ? 'gst_registration_cert.pdf'
                                        : null;
                              });
                            },
                          ),
                        ],
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 5: YARD & EQUIPMENT PHOTOS =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.warehouse_outlined,
                      title: 'Yard & Equipment Photos',
                      subtitle:
                          'Visual verification of godown premises, weighing scale & safety equipment',
                      children: [
                        _buildYardPhotoTile(
                          title: '1. Main Yard Gate & Signboard',
                          isUploaded: _hasYardEntrancePhoto,
                          onTap: () => setState(() =>
                              _hasYardEntrancePhoto = !_hasYardEntrancePhoto),
                        ),
                        AppSpacing.h10,
                        _buildYardPhotoTile(
                          title: '2. Scrap Storage & Segregation Area',
                          isUploaded: _hasYardStoragePhoto,
                          onTap: () => setState(() =>
                              _hasYardStoragePhoto = !_hasYardStoragePhoto),
                        ),
                        AppSpacing.h10,
                        _buildYardPhotoTile(
                          title: '3. Electronic Weighbridge / Digital Scale',
                          isUploaded: _hasWeighbridgePhoto,
                          onTap: () => setState(() =>
                              _hasWeighbridgePhoto = !_hasWeighbridgePhoto),
                        ),
                        AppSpacing.h10,
                        _buildYardPhotoTile(
                          title: '4. Fire Safety & Environmental Measures',
                          isUploaded: _hasFireSafetyPhoto,
                          onTap: () => setState(() =>
                              _hasFireSafetyPhoto = !_hasFireSafetyPhoto),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 6: BANK ACCOUNT DETAILS =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.account_balance_outlined,
                      title: 'Bank Account Details',
                      subtitle:
                          'Direct bank transfer for your scrap collection settlements and payouts',
                      children: [
                        _buildFieldLabel('ACCOUNT HOLDER NAME *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _accountHolderController,
                          hint: 'Enter account holder name',
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('BANK NAME *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _bankNameController,
                          hint: 'e.g. HDFC Bank, SBI, ICICI Bank',
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('BANK ACCOUNT NUMBER *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _bankAccountController,
                          hint: 'Enter bank account number',
                          keyboardType: TextInputType.number,
                          obscureText: _obscureBankAccount,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureBankAccount
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 19,
                              color: const Color(0xFF64748B),
                            ),
                            onPressed: () => setState(() =>
                                _obscureBankAccount = !_obscureBankAccount),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('CONFIRM BANK ACCOUNT NUMBER *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _confirmAccountController,
                          hint: 'Re-enter bank account number',
                          keyboardType: TextInputType.number,
                          borderColor: !_isAccountMatched
                              ? AppColors.error
                              : const Color(0xFFE2E8F0),
                          onChanged: (_) => setState(() {}),
                        ),
                        if (!_isAccountMatched) ...[
                          AppSpacing.h4,
                          const Text(
                            'Account numbers do not match',
                            style: TextStyle(
                              color: AppColors.error,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                        AppSpacing.h12,
                        _buildFieldLabel('IFSC CODE *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _ifscController,
                          hint: 'HDFC0001234',
                          textCapitalization: TextCapitalization.characters,
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('ACCOUNT TYPE *'),
                        AppSpacing.h6,
                        _buildDropdown(
                          value: _accountType,
                          options: _accountTypeOptions,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _accountType = val);
                            }
                          },
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 7: STATUTORY DECLARATION =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: _agreedToDeclaration,
                              activeColor: AppColors.brandGreenDark,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0),
                              ),
                              onChanged: (val) {
                                setState(() {
                                  _agreedToDeclaration = val ?? false;
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'I hereby declare that all uploaded documents and yard information are true and authentic. I confirm that our scrap processing complies with local municipal anti-theft laws, SPCB environmental standards, and MetKart partner guidelines.',
                              style: TextStyle(
                                color: Color(0xFF334155),
                                fontSize: 12.0,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h24,

                  // ================= SUBMIT ACTION BUTTON =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _onSubmit,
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
                              'SUBMIT APPLICATION',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                            AppSpacing.w8,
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

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 5 of 5)
            const RegistrationHeaderBar(
              title: 'Documents & Verification',
              currentStep: 5,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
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
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    icon,
                    size: 18,
                    color: AppColors.brandGreenDark,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.brandGreenDark,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.h6,
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 12.0,
              height: 1.35,
            ),
          ),
          AppSpacing.h14,
          ...children,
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
    bool obscureText = false,
    int maxLines = 1,
    Widget? suffixIcon,
    Color? borderColor,
    ValueChanged<String>? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: borderColor ?? const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        obscureText: obscureText,
        maxLines: maxLines,
        onChanged: onChanged,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 13.5,
          ),
          suffixIcon: suffixIcon,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14.0, vertical: 13.0),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildRadioOption({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? AppColors.brandGreenDark
                    : const Color(0xFF94A3B8),
                width: 1.5,
              ),
            ),
            child: isSelected
                ? const Center(
                    child: Icon(
                      Icons.circle,
                      size: 9,
                      color: AppColors.brandGreenDark,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(
              color: isSelected
                  ? AppColors.brandGreenDark
                  : const Color(0xFF64748B),
              fontSize: 12.5,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadBox({
    required String title,
    required String subtitle,
    required bool isUploaded,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 13.0),
      decoration: BoxDecoration(
        color: isUploaded ? const Color(0xFFF0FDF4) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color:
              isUploaded ? const Color(0xFF86EFAC) : const Color(0xFFCBD5E1),
          style: BorderStyle.solid,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: isUploaded
                  ? const Color(0xFFDCFCE7)
                  : const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(
              isUploaded
                  ? Icons.check_circle_rounded
                  : Icons.cloud_upload_outlined,
              size: 20,
              color: isUploaded
                  ? AppColors.brandGreenDark
                  : const Color(0xFF64748B),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 13.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: isUploaded
                        ? AppColors.brandGreenDark
                        : const Color(0xFF64748B),
                    fontSize: 11.5,
                    fontWeight:
                        isUploaded ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
              decoration: BoxDecoration(
                color: isUploaded
                    ? const Color(0xFFDCFCE7)
                    : AppColors.brandGreenDark,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Text(
                isUploaded ? 'Change' : 'Upload',
                style: TextStyle(
                  color: isUploaded
                      ? AppColors.brandGreenDark
                      : Colors.white,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildYardPhotoTile({
    required String title,
    required bool isUploaded,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: isUploaded ? const Color(0xFFF0FDF4) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isUploaded
                ? const Color(0xFF86EFAC)
                : const Color(0xFFCBD5E1),
          ),
        ),
        child: Row(
          children: [
            Icon(
              isUploaded
                  ? Icons.check_circle_rounded
                  : Icons.add_photo_alternate_outlined,
              size: 20,
              color: isUploaded
                  ? AppColors.brandGreenDark
                  : const Color(0xFF64748B),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isUploaded
                      ? const Color(0xFF1E293B)
                      : const Color(0xFF64748B),
                  fontSize: 12.5,
                  fontWeight: isUploaded ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              decoration: BoxDecoration(
                color: isUploaded
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Text(
                isUploaded ? 'Attached' : 'Add Photo',
                style: TextStyle(
                  color: isUploaded
                      ? AppColors.brandGreenDark
                      : const Color(0xFF475569),
                  fontSize: 11.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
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
        color: Colors.white,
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
                  fontSize: 13.5,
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
