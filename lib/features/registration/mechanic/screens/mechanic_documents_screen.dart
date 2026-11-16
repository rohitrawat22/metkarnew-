import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

/// Screen 5 of Mechanic Registration: Documents & Bank Account Verification.
///
/// Features:
/// - Standard RegistrationHeaderBar (Step 5 of 5)
/// - Step 5 progress bar indicator
/// - PAN Card details & document upload
/// - Aadhaar Card details & document upload
/// - GST Certificate conditional selection & upload
/// - Workshop & Pollution Certificate conditional selection & upload
/// - Bank Account Details with mismatch validation
/// - Mandatory declaration checkbox
/// - Proceed to Mechanic Registration Success screen
class MechanicDocumentsScreen extends StatefulWidget {
  const MechanicDocumentsScreen({super.key});

  @override
  State<MechanicDocumentsScreen> createState() =>
      _MechanicDocumentsScreenState();
}

class _MechanicDocumentsScreenState extends State<MechanicDocumentsScreen> {
  final ScrollController _scrollController = ScrollController();

  // --- PAN Controllers ---
  final TextEditingController _panNumberController =
      TextEditingController(text: 'ABCDE1234F');
  final TextEditingController _panOwnerNameController =
      TextEditingController(text: 'Rahul Sharma');
  final TextEditingController _panDobController =
      TextEditingController(text: '15/08/1992');
  String? _uploadedPanFileName = 'pan_card_rahul.pdf';

  // --- Aadhaar Controllers ---
  final TextEditingController _aadhaarNumberController =
      TextEditingController(text: '4567 8901 2345');
  final TextEditingController _aadhaarNameController =
      TextEditingController(text: 'Rahul Sharma');
  final TextEditingController _aadhaarAddressController = TextEditingController(
      text: 'Shop 12, Auto Complex, Sector 18, Noida, Uttar Pradesh - 201301');
  String? _uploadedAadhaarFileName = 'aadhaar_front_back.pdf';

  // --- GST Controllers ---
  bool _hasGst = false;
  final TextEditingController _gstNumberController =
      TextEditingController(text: '07AAAAA0000A1Z5');
  final TextEditingController _gstBusinessNameController =
      TextEditingController(text: 'Speedy Auto Care & Services');
  String? _uploadedGstFileName;

  // --- Workshop & Pollution Certificate Controllers ---
  bool _hasWorkshopLicense = false;
  final TextEditingController _workshopLicenseController =
      TextEditingController(text: 'DL-WKS-2024-9841');
  String? _uploadedWorkshopFileName;

  // --- Bank Account Controllers ---
  final TextEditingController _bankAccountController =
      TextEditingController(text: '98765432101234');
  final TextEditingController _confirmAccountController =
      TextEditingController(text: '98765432101234');
  final TextEditingController _ifscController =
      TextEditingController(text: 'SBIN0001234');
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
    _gstNumberController.dispose();
    _gstBusinessNameController.dispose();
    _workshopLicenseController.dispose();
    _bankAccountController.dispose();
    _confirmAccountController.dispose();
    _ifscController.dispose();
    super.dispose();
  }

  bool get _isAccountMatched =>
      _confirmAccountController.text.isEmpty ||
      _bankAccountController.text == _confirmAccountController.text;

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1992, 8, 15),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.brandGreenDark,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final formatted =
          "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      setState(() {
        _panDobController.text = formatted;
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
        'Please accept the declaration to submit your application.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Navigate directly to Mechanic Registration Success screen
    Get.toNamed(AppRoutes.mechanicSuccess);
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

                  // Step Progress Line on the screen (Step 5 of 5)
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
                      title: 'PAN Card',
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
                            onPressed: _pickDate,
                          ),
                        ),
                        AppSpacing.h14,
                        _buildUploadBox(
                          title: 'UPLOAD PAN CARD',
                          subtitle: _uploadedPanFileName != null
                              ? 'File: $_uploadedPanFileName'
                              : 'Clear & readable image or PDF (Max 5MB)',
                          isUploaded: _uploadedPanFileName != null,
                          onTap: () {
                            setState(() {
                              _uploadedPanFileName = _uploadedPanFileName == null
                                  ? 'pan_card_rahul.pdf'
                                  : null;
                            });
                            Get.snackbar(
                              _uploadedPanFileName != null
                                  ? 'PAN Card Uploaded'
                                  : 'PAN Card Removed',
                              _uploadedPanFileName != null
                                  ? 'pan_card_rahul.pdf selected'
                                  : 'You can select a new file',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 2: AADHAAR CARD DETAILS =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.badge_outlined,
                      title: 'AADHAAR CARD DETAILS',
                      subtitle:
                          'Enter valid 12-digit Aadhaar for KYC verification',
                      children: [
                        _buildFieldLabel('AADHAAR NUMBER *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarNumberController,
                          hint: '1234 5678 9012',
                          keyboardType: TextInputType.number,
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('ENTER FULL NAME *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarNameController,
                          hint: 'Enter full name as per Aadhaar',
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel(
                            'PERMANENT ADDRESS (AS PER AADHAAR)'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _aadhaarAddressController,
                          hint: 'Enter your permanent address',
                          maxLines: 2,
                        ),
                        AppSpacing.h14,
                        _buildUploadBox(
                          title: 'UPLOAD AADHAAR CARD',
                          subtitle: _uploadedAadhaarFileName != null
                              ? 'File: $_uploadedAadhaarFileName'
                              : 'Front & back photo or PDF (Max 5MB)',
                          isUploaded: _uploadedAadhaarFileName != null,
                          onTap: () {
                            setState(() {
                              _uploadedAadhaarFileName =
                                  _uploadedAadhaarFileName == null
                                      ? 'aadhaar_front_back.pdf'
                                      : null;
                            });
                            Get.snackbar(
                              _uploadedAadhaarFileName != null
                                  ? 'Aadhaar Card Uploaded'
                                  : 'Aadhaar Card Removed',
                              _uploadedAadhaarFileName != null
                                  ? 'aadhaar_front_back.pdf selected'
                                  : 'You can select a new file',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 3: GST CERTIFICATE =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.receipt_long_outlined,
                      title: 'GST Certificate',
                      subtitle:
                          'Select if your workshop holds a registered GSTIN',
                      children: [
                        const Text(
                          'DO YOU HAVE A GST REGISTERED?',
                          style: TextStyle(
                            color: Color(0xFF334155),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                        AppSpacing.h8,
                        Row(
                          children: [
                            _buildRadioOption(
                              title: 'YES',
                              isSelected: _hasGst,
                              onTap: () {
                                setState(() {
                                  _hasGst = true;
                                });
                              },
                            ),
                            const SizedBox(width: 24),
                            _buildRadioOption(
                              title: 'NO',
                              isSelected: !_hasGst,
                              onTap: () {
                                setState(() {
                                  _hasGst = false;
                                });
                              },
                            ),
                          ],
                        ),
                        if (_hasGst) ...[
                          AppSpacing.h14,
                          _buildFieldLabel('GSTIN NUMBER *'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstNumberController,
                            hint: '07AAAAA0000A1Z5',
                            textCapitalization: TextCapitalization.characters,
                          ),
                          AppSpacing.h12,
                          _buildFieldLabel('LEGAL BUSINESS NAME *'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _gstBusinessNameController,
                            hint: 'Enter legal registered business name',
                          ),
                          AppSpacing.h14,
                          _buildUploadBox(
                            title: 'UPLOAD GST CERTIFICATE',
                            subtitle: _uploadedGstFileName != null
                                ? 'File: $_uploadedGstFileName'
                                : 'Upload GST registration document',
                            isUploaded: _uploadedGstFileName != null,
                            onTap: () {
                              setState(() {
                                _uploadedGstFileName =
                                    _uploadedGstFileName == null
                                        ? 'gst_certificate.pdf'
                                        : null;
                              });
                            },
                          ),
                        ],
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 4: WORKSHOP & POLLUTION CERTIFICATE =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.verified_user_outlined,
                      title: 'WORKSHOP & POLLUTION CERTIFICATE',
                      subtitle:
                          'Workshop establishment license or state pollution control certificate',
                      children: [
                        const Text(
                          'DO YOU HAVE WORKSHOP LICENSE / POLLUTION CERTIFICATE?',
                          style: TextStyle(
                            color: Color(0xFF334155),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                        AppSpacing.h8,
                        Row(
                          children: [
                            _buildRadioOption(
                              title: 'YES',
                              isSelected: _hasWorkshopLicense,
                              onTap: () {
                                setState(() {
                                  _hasWorkshopLicense = true;
                                });
                              },
                            ),
                            const SizedBox(width: 24),
                            _buildRadioOption(
                              title: 'NO',
                              isSelected: !_hasWorkshopLicense,
                              onTap: () {
                                setState(() {
                                  _hasWorkshopLicense = false;
                                });
                              },
                            ),
                          ],
                        ),
                        if (_hasWorkshopLicense) ...[
                          AppSpacing.h14,
                          _buildFieldLabel('LICENSE / CERTIFICATE NUMBER *'),
                          AppSpacing.h6,
                          _buildTextInput(
                            controller: _workshopLicenseController,
                            hint: 'Enter license number',
                          ),
                          AppSpacing.h14,
                          _buildUploadBox(
                            title: 'UPLOAD WORKSHOP / POLLUTION CERTIFICATE',
                            subtitle: _uploadedWorkshopFileName != null
                                ? 'File: $_uploadedWorkshopFileName'
                                : 'Upload valid establishment or pollution certificate',
                            isUploaded: _uploadedWorkshopFileName != null,
                            onTap: () {
                              setState(() {
                                _uploadedWorkshopFileName =
                                    _uploadedWorkshopFileName == null
                                        ? 'workshop_license.pdf'
                                        : null;
                              });
                            },
                          ),
                        ],
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // ================= CARD 5: BANK ACCOUNT DETAILS =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.account_balance_outlined,
                      title: 'BANK ACCOUNT DETAILS',
                      subtitle:
                          'Bank account for receiving customer payouts and service fees',
                      children: [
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
                              size: 18,
                              color: const Color(0xFF64748B),
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureBankAccount = !_obscureBankAccount;
                              });
                            },
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('RE-ENTER BANK ACCOUNT NUMBER *'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _confirmAccountController,
                          hint: 'Re-enter account number',
                          keyboardType: TextInputType.number,
                          borderColor: !_isAccountMatched
                              ? const Color(0xFFEF4444)
                              : null,
                          onChanged: (_) => setState(() {}),
                        ),
                        if (!_isAccountMatched) ...[
                          AppSpacing.h4,
                          const Text(
                            'Bank account number does not match',
                            style: TextStyle(
                              color: Color(0xFFEF4444),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        AppSpacing.h12,
                        _buildFieldLabel('IFSC CODE (11 CHARACTERS)*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _ifscController,
                          hint: 'SBIN0001234',
                          textCapitalization: TextCapitalization.characters,
                        ),
                        AppSpacing.h12,
                        _buildFieldLabel('ACCOUNT TYPE *'),
                        AppSpacing.h6,
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _accountType,
                              isExpanded: true,
                              icon: const Icon(
                                Icons.arrow_drop_down,
                                color: Color(0xFF64748B),
                              ),
                              items: _accountTypeOptions.map((type) {
                                return DropdownMenuItem<String>(
                                  value: type,
                                  child: Text(
                                    type,
                                    style: const TextStyle(
                                      color: Color(0xFF1E293B),
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() {
                                    _accountType = value;
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h20,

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
                        color: AppColors.brandGreenDark,
                        borderRadius: BorderRadius.circular(14.0),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x18000000),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Theme(
                            data: ThemeData(
                              unselectedWidgetColor: Colors.white70,
                            ),
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: Checkbox(
                                value: _agreedToDeclaration,
                                activeColor: Colors.white,
                                checkColor: AppColors.brandGreenDark,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                onChanged: (val) {
                                  setState(() {
                                    _agreedToDeclaration = val ?? false;
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'I hereby declare that all information and documents provided are genuine, authentic and accurate to the best of my knowledge.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                height: 1.35,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h20,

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
                                fontSize: 14.0,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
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

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 5 of 5)
            const RegistrationHeaderBar(
              title: 'Mechanic Documents',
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
      padding: const EdgeInsets.all(16.0),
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
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isUploaded
                  ? const Color(0xFFDCFCE7)
                  : const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Icon(
              isUploaded
                  ? Icons.check_circle_rounded
                  : Icons.cloud_upload_outlined,
              color: AppColors.brandGreenDark,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: isUploaded
                        ? AppColors.brandGreenDark
                        : const Color(0xFF94A3B8),
                    fontSize: 10.5,
                    fontWeight: isUploaded ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.brandGreenDark,
              side: const BorderSide(
                color: AppColors.brandGreenDark,
                width: 1.2,
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            child: Text(
              isUploaded ? 'Replace' : 'Choose File',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
