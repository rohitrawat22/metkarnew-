import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';
import '../widgets/shopkeeper_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

/// Screen for Step 5 of Shopkeeper Onboarding:
/// Bank Account Details, Passbook & Cancelled Cheque, and UPI Details.
class ShopkeeperBankingScreen extends StatefulWidget {
  const ShopkeeperBankingScreen({super.key});

  @override
  State<ShopkeeperBankingScreen> createState() =>
      _ShopkeeperBankingScreenState();
}

class _ShopkeeperBankingScreenState extends State<ShopkeeperBankingScreen> {
  // Bank Account Controllers
  final TextEditingController _bankAccountController =
      TextEditingController(text: '987654321234');
  final TextEditingController _confirmAccountController =
      TextEditingController(text: '987654321234');
  final TextEditingController _ifscController =
      TextEditingController(text: 'SBIN0001234');
  String _accountType = 'Savings A/C';
  bool _obscureBankAccount = true;

  // Passbook / Cheque Controllers
  bool _hasUploadedCheque = true;

  // UPI Controllers
  final TextEditingController _upiController =
      TextEditingController(text: 'metkart.shop@okhdfcbank');

  final ScrollController _scrollController = ScrollController();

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

  @override
  Widget build(BuildContext context) {
    final headerHeight = ShopkeeperHeaderBar.getHeight(context);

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
                      'Enter banking & settlement details for earnings deposit',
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
                      subtitle:
                          'This is where MetKart will deposit your earnings.',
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
                              color: const Color(0xFFFEE2E2),
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  color: Color(0xFFEF4444),
                                  size: 16,
                                ),
                                AppSpacing.w6,
                                Text(
                                  'Account Number Mismatch',
                                  style: TextStyle(
                                    color: Color(0xFFB91C1C),
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        AppSpacing.h14,
                        _buildFieldLabel('Enter IFSC Code*'),
                        AppSpacing.h6,
                        _buildTextInput(
                          controller: _ifscController,
                          hint: 'SBIN0001234',
                          textCapitalization: TextCapitalization.characters,
                          suffixIcon: const Icon(
                            Icons.check_circle_outline,
                            color: AppColors.brandGreenDark,
                            size: 20,
                          ),
                        ),
                        AppSpacing.h4,
                        const Padding(
                          padding: EdgeInsets.only(left: 4.0),
                          child: Text(
                            'State Bank of India • Verified Branch',
                            style: TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        AppSpacing.h14,
                        _buildFieldLabel('Account Type*'),
                        AppSpacing.h6,
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFCBD5E1)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _accountType,
                              isExpanded: true,
                              icon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Color(0xFF64748B),
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value: 'Savings A/C',
                                  child: Text(
                                    'Savings A/C',
                                    style: TextStyle(
                                      color: Color(0xFF1E293B),
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                DropdownMenuItem(
                                  value: 'Current A/C',
                                  child: Text(
                                    'Current A/C',
                                    style: TextStyle(
                                      color: Color(0xFF1E293B),
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() {
                                    _accountType = val;
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 2: PASSBOOK & CANCEL CHEQUE DETAILS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.description_outlined,
                      title: 'PASSBOOK & CANCEL CHEQUE DETAILS',
                      subtitle:
                          'Upload a clear copy of your bank passbook (front page) or cancelled cheque showing account number, name, and IFSC code.',
                      children: [
                        _buildFieldLabel(
                            'Upload Passbook / Cancelled Cheque*'),
                        AppSpacing.h8,
                        if (_hasUploadedCheque)
                          Container(
                            padding: const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: const Color(0xFFE8DCBE),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F5E9),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    color: AppColors.brandGreenDark,
                                    size: 22,
                                  ),
                                ),
                                AppSpacing.w12,
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'cancelled_cheque.jpg',
                                        style: TextStyle(
                                          color: Color(0xFF1E293B),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        '1.4 MB • Uploaded',
                                        style: TextStyle(
                                          color: Color(0xFF94A3B8),
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.snackbar(
                                      'Re-upload',
                                      'Select passbook or cheque image.',
                                      snackPosition: SnackPosition.BOTTOM,
                                    );
                                  },
                                  child: const Row(
                                    children: [
                                      Icon(
                                        Icons.refresh_rounded,
                                        size: 16,
                                        color: AppColors.brandGreenDark,
                                      ),
                                      AppSpacing.w4,
                                      Text(
                                        'Re-upload',
                                        style: TextStyle(
                                          color: AppColors.brandGreenDark,
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          _buildUploadBox(
                            title: 'Tap to upload Passbook / Cancelled Cheque',
                            subtitle: 'PDF, JPEG, PNG (under 5 MB)',
                            onTap: () {
                              setState(() {
                                _hasUploadedCheque = true;
                              });
                            },
                          ),
                        AppSpacing.h4,
                        const Padding(
                          padding: EdgeInsets.only(left: 4.0),
                          child: Text(
                            'Accepted formats: PDF, JPEG, PNG (under 5 MB)',
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // CARD 3: UPI DETAILS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildSectionCard(
                      icon: Icons.qr_code_2_rounded,
                      title: 'UPI DETAILS',
                      subtitle:
                          'Add your UPI ID (VPA) for fast daily settlement and direct payment credit.',
                      children: [
                        _buildFieldLabel('Enter UPI ID / VPA*'),
                        AppSpacing.h6,
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: const Color(0xFFCBD5E1)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _upiController,
                                  style: const TextStyle(
                                    color: Color(0xFF1E293B),
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: 'e.g. mobile@upi',
                                    hintStyle: TextStyle(
                                      color: Color(0xFF94A3B8),
                                      fontSize: 13.5,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 14.0,
                                      vertical: 13.0,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                    vertical: 6.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F5E9),
                                    borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      color: const Color(0xFFA7F3D0),
                                    ),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(
                                        Icons.check_circle_outline,
                                        size: 15,
                                        color: AppColors.brandGreenDark,
                                      ),
                                      AppSpacing.w4,
                                      Text(
                                        'Verified',
                                        style: TextStyle(
                                          color: AppColors.brandGreenDark,
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        AppSpacing.h12,
                        Row(
                          children: [
                            const Text(
                              'Supported: ',
                              style: TextStyle(
                                color: Color(0xFF92400E),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            AppSpacing.w6,
                            _buildAppBadge('Google Pay'),
                            AppSpacing.w6,
                            _buildAppBadge('PhonePe'),
                            AppSpacing.w6,
                            _buildAppBadge('Paytm'),
                            AppSpacing.w6,
                            _buildAppBadge('BHIM'),
                          ],
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.h16,

                  // NOTE BANNER
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 12.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: const Color(0xFFE8DCBE)),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            size: 18,
                            color: AppColors.brandGreenDark,
                          ),
                          AppSpacing.w10,
                          Expanded(
                            child: Text(
                              'Click button to verify bank account details are correct',
                              style: TextStyle(
                                color: Color(0xFF334155),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  AppSpacing.h20,

                  // ACTION BUTTON: VERIFY & PROCEED TO NEXT
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.offAllNamed(AppRoutes.shopkeeperSuccess);
                        },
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
                              'VERIFY & PROCEED TO NEXT',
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

            // 2. SHOPKEEPER ONBOARDING APP BAR (Step 5 of 5)
            const ShopkeeperHeaderBar(
              currentStep: 5,
              totalSteps: 5,
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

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
        border: Border.all(color: const Color(0xFFE8DCBE)),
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
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Icon(icon, size: 18, color: AppColors.brandGreenDark),
              ),
              AppSpacing.w8,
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
          AppSpacing.h6,
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 11.5,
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
    bool obscureText = false,
    Widget? suffixIcon,
    Color? borderColor,
    ValueChanged<String>? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: borderColor ?? const Color(0xFFCBD5E1)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        obscureText: obscureText,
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

  Widget _buildAppBadge(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 3.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(6.0),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Text(
        name,
        style: const TextStyle(
          color: Color(0xFF92400E),
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildUploadBox({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 14.0),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: const Color(0xFFCBD5E1),
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Icon(
                Icons.file_upload_outlined,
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
                      color: Color(0xFF1E293B),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 11,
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
}
