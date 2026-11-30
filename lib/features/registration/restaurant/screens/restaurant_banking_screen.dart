// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';
import '../controllers/restaurant_controller.dart';

/// Step 5 of 5 in Restaurant Onboarding:
/// Bank Account Details, Passbook & Cancelled Cheque, and UPI Settlement Details.
class RestaurantBankingScreen extends StatefulWidget {
  const RestaurantBankingScreen({super.key});

  @override
  State<RestaurantBankingScreen> createState() =>
      _RestaurantBankingScreenState();
}

class _RestaurantBankingScreenState extends State<RestaurantBankingScreen> {
  final ScrollController _scrollController = ScrollController();

  // Bank Account Controllers
  final TextEditingController _bankAccountController = TextEditingController(
    text: '987654321234',
  );
  final TextEditingController _confirmAccountController = TextEditingController(
    text: '987654321234',
  );
  final TextEditingController _ifscController = TextEditingController(
    text: 'SBIN0001234',
  );
  String _accountType = 'Current A/C';
  bool _obscureBankAccount = true;

  // Passbook / Cheque Controllers
  // Handled via RestaurantController.ensure().bankProofPath

  // UPI Controllers
  final TextEditingController _upiController = TextEditingController(
    text: 'thegourmetkitchen@okhdfcbank',
  );

  @override
  void initState() {
    super.initState();
    final c = RestaurantController.ensure();
    if (c.bankAccountController.text.isNotEmpty) {
      _bankAccountController.text = c.bankAccountController.text;
    }
    if (c.confirmAccountController.text.isNotEmpty) {
      _confirmAccountController.text = c.confirmAccountController.text;
    }
    if (c.ifscController.text.isNotEmpty) {
      _ifscController.text = c.ifscController.text;
    }
    if (c.accountType.value.isNotEmpty) {
      _accountType = c.accountType.value;
    }
    if (c.upiController.text.isNotEmpty) {
      _upiController.text = c.upiController.text;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _bankAccountController.dispose();
    _confirmAccountController.dispose();
    _ifscController.dispose();
    _upiController.dispose();
    super.dispose();
  }

  bool get _isAccountMatched =>
      _confirmAccountController.text.isEmpty ||
      _bankAccountController.text == _confirmAccountController.text;

  void _submitBankingDetails() {
    final account = _bankAccountController.text.trim();
    final confirm = _confirmAccountController.text.trim();
    final ifsc = _ifscController.text.trim();

    if (account.isEmpty || account.length < 9) {
      Get.snackbar(
        'Account Number Required',
        'Please enter a valid bank account number.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (account != confirm) {
      Get.snackbar(
        'Account Mismatch',
        'The confirmation account number does not match.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (ifsc.isEmpty || ifsc.length != 11) {
      Get.snackbar(
        'IFSC Code Required',
        'Please enter a valid 11-character IFSC code.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    final c = RestaurantController.ensure();
    c.bankAccountController.text = _bankAccountController.text.trim();
    c.confirmAccountController.text = _confirmAccountController.text.trim();
    c.ifscController.text = _ifscController.text.trim().toUpperCase();
    c.accountType.value = _accountType;
    c.upiController.text = _upiController.text.trim();

    c.submitRestaurantOnboarding();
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
        backgroundColor: const Color(0xFFFBFBFB),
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

                  // Step Progress Line on the screen (Step 5 of 5 - 100% complete)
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
                      'Enter banking & settlement details for restaurant earnings deposit',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 1: BANK ACCOUNT DETAILS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.account_balance_outlined,
                      title: 'BANK ACCOUNT DETAILS',
                      subtitle: 'This is where MetKart will deposit your food orders & dining earnings.',
                      children: [
                        _buildFieldLabel('Bank Account Number*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _bankAccountController,
                          hint: 'Enter account number',
                          keyboardType: TextInputType.number,
                          obscureText: _obscureBankAccount,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureBankAccount
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 20,
                              color: const Color(0xFF64748B),
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureBankAccount = !_obscureBankAccount;
                              });
                            },
                          ),
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Re-enter Bank Account Number*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _confirmAccountController,
                          hint: 'Re-enter account number',
                          keyboardType: TextInputType.number,
                          borderColor: _isAccountMatched
                              ? null
                              : const Color(0xFFEF4444),
                          onChanged: (_) => setState(() {}),
                        ),
                        if (!_isAccountMatched) ...[
                          AppSpacing.h6,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 6.0,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF2F2),
                              borderRadius: BorderRadius.circular(6.0),
                              border: Border.all(
                                color: const Color(0xFFFCA5A5),
                                width: 0.8,
                              ),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.error_outline_rounded,
                                  size: 14,
                                  color: Color(0xFFDC2626),
                                ),
                                AppSpacing.w6,
                                Text(
                                  'Account numbers do not match',
                                  style: TextStyle(
                                    color: Color(0xFFDC2626),
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        AppSpacing.h14,
                        _buildFieldLabel('IFSC Code*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _ifscController,
                          hint: 'SBIN0001234',
                          textCapitalization: TextCapitalization.characters,
                          maxLength: 11,
                          suffixIcon: const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.brandGreenDark,
                            size: 20,
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                        AppSpacing.h10,

                        // Verified Bank Name & Branch Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12.0,
                            vertical: 10.0,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0FDF4),
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                              color: const Color(0xFFBBF7D0),
                              width: 1.0,
                            ),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.verified_rounded,
                                size: 18,
                                color: AppColors.brandGreenDark,
                              ),
                              AppSpacing.w10,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'State Bank of India',
                                      style: TextStyle(
                                        color: AppColors.brandGreenDark,
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Branch: Sector 62, Noida • Verified',
                                      style: TextStyle(
                                        color: Color(0xFF166534),
                                        fontSize: 11.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.h14,
                        _buildFieldLabel('Account Type*'),
                        AppSpacing.h8,
                        Row(
                          children: [
                            _buildAccountTypeChip('Current A/C'),
                            AppSpacing.w12,
                            _buildAccountTypeChip('Savings A/C'),
                          ],
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 2: CANCELLED CHEQUE / PASSBOOK
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.receipt_long_outlined,
                      title: 'CANCELLED CHEQUE / PASSBOOK',
                      subtitle: 'Upload a cancelled cheque or front page of bank passbook for account verification.',
                      children: [
                        _buildFieldLabel('Upload Cheque / Passbook*'),
                        AppSpacing.h6,
                        Obx(() {
                          final c = RestaurantController.ensure();
                          final path = c.bankProofPath.value;
                          final hasFile = path != null && path.isNotEmpty;
                          final fileName = c.bankProofFileName.value;

                          if (hasFile) {
                            return _buildUploadedFileCard(
                              fileName: fileName,
                              fileSizeInfo:
                                  'Document selected • Ready to submit',
                              onReupload: () => c.pickBankProof(),
                            );
                          }
                          return _buildUploadBox(
                            title: 'Tap to upload Cheque or Passbook',
                            subtitle: 'PDF, JPG or PNG up to 5MB',
                            onTap: () => c.pickBankProof(),
                          );
                        }),
                        AppSpacing.h10,
                        _buildGuidelineBox(
                          prefix: 'Important Note: ',
                          text: 'Account number, IFSC code, and Restaurant / Owner name must be clearly printed on the uploaded document.',
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 3: UPI SETTLEMENT DETAILS (Optional)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.qr_code_rounded,
                      title: 'UPI SETTLEMENT DETAILS',
                      subtitle: 'Optional: Add your UPI ID for instant daily payouts and fast settlements.',
                      children: [
                        _buildFieldLabel('Virtual Payment Address (UPI ID)'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _upiController,
                          hint: 'restaurant@upi',
                          suffixIcon: Container(
                            margin: const EdgeInsets.all(8.0),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical: 4.0,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0FDF4),
                              borderRadius: BorderRadius.circular(6.0),
                              border: Border.all(
                                color: const Color(0xFFBBF7D0),
                                width: 1.0,
                              ),
                            ),
                            child: const Text(
                              'VERIFIED',
                              style: TextStyle(
                                color: AppColors.brandGreenDark,
                                fontSize: 10.0,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                        ),
                        AppSpacing.h8,
                        const Text(
                          'Direct bank settlements will be credited to this UPI ID or verified bank account.',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11.0,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // Security note
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.lock_outline_rounded,
                            size: 18,
                            color: AppColors.brandGreenDark,
                          ),
                          AppSpacing.w10,
                          Expanded(
                            child: Text(
                              'Your bank details are encrypted and securely verified following regulatory guidelines.',
                              style: TextStyle(
                                color: Color(0xFF475569),
                                fontSize: 11.5,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h24,

                  // ACTION BUTTON: SUBMIT REGISTRATION
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: Obx(() {
                        final isBusy =
                            RestaurantController.ensure().isSubmitting.value;

                        return ElevatedButton(
                          onPressed: isBusy ? null : _submitBankingDetails,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brandGreenDark,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25.0),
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
                                    Text(
                                      'SUBMIT REGISTRATION',
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    AppSpacing.w8,
                                    Icon(Icons.arrow_forward_rounded, size: 18),
                                  ],
                                ),
                        );
                      }),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // 2. GREEN APP BAR (Layer 2: Positioned on top with Step 5 of 5)
            const RegistrationHeaderBar(
              title: 'Banking & Settlement',
              currentStep: 5,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // HELPER WIDGETS
  // ==========================================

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
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFE8D375), width: 1.2),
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
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(6.0),
                ),
                child: Icon(icon, color: AppColors.brandGreenDark, size: 17),
              ),
              AppSpacing.w10,
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 11.5,
              height: 1.35,
              fontWeight: FontWeight.w400,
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
        color: AppColors.authTitleGold,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildTextInput({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
    Widget? suffixIcon,
    Color? borderColor,
    bool obscureText = false,
    int? maxLength,
    ValueChanged<String>? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: borderColor ?? const Color(0xFFE8D375),
          width: 1.1,
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        obscureText: obscureText,
        maxLength: maxLength,
        onChanged: onChanged,
        buildCounter: (
          context, {
          required currentLength,
          required isFocused,
          maxLength,
        }) => null,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13.0),
          suffixIcon: suffixIcon,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14.0,
            vertical: 13.0,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildAccountTypeChip(String label) {
    final isSelected = _accountType == label;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _accountType = label;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFE8F5E9) : Colors.white,
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(
              color: isSelected
                  ? AppColors.brandGreenDark
                  : const Color(0xFFCBD5E1),
              width: isSelected ? 1.5 : 1.0,
            ),
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isSelected) ...[
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 16,
                    color: AppColors.brandGreenDark,
                  ),
                  AppSpacing.w6,
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.brandGreenDark
                        : const Color(0xFF334155),
                    fontSize: 12.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUploadedFileCard({
    required String fileName,
    required String fileSizeInfo,
    required VoidCallback onReupload,
  }) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE8D375), width: 1.1),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFAF8EE),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: const Icon(
              Icons.picture_as_pdf_outlined,
              color: AppColors.authTitleGold,
              size: 22,
            ),
          ),
          AppSpacing.w12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  fileSizeInfo,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.info_outline,
              size: 19,
              color: AppColors.brandGreenDark,
            ),
            onPressed: () {
              Get.snackbar(
                'Document Info',
                'Cancelled cheque or passbook is verified for settlement deposits.',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6.0),
          ),
          IconButton(
            icon: const Icon(
              Icons.refresh_rounded,
              size: 19,
              color: AppColors.brandGreenDark,
            ),
            onPressed: onReupload,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6.0),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadBox({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 14.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          color: const Color(0xFFFBFDFC),
          border: Border.all(color: const Color(0xFFE8DCBE), width: 1.0),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(color: const Color(0xFFA7F3D0), width: 1.0),
              ),
              child: const Icon(
                Icons.upload_file_outlined,
                color: AppColors.brandGreenDark,
                size: 20,
              ),
            ),
            AppSpacing.w12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.brandGreenDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuidelineBox({required String prefix, required String text}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF7F0),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFD1EFE0), width: 1.0),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: prefix,
              style: const TextStyle(
                color: Color(0xFF0F5132),
                fontSize: 11.0,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
            TextSpan(
              text: text,
              style: const TextStyle(
                color: Color(0xFF1E3A2B),
                fontSize: 11.0,
                fontWeight: FontWeight.w400,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
