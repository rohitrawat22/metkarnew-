import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';

/// Screen for adding a new bank account for vendor payouts.
/// Represents "Add Bank Acc..." from vendor mockup.
class AddBankAccountScreen extends StatefulWidget {
  const AddBankAccountScreen({super.key});

  @override
  State<AddBankAccountScreen> createState() => _AddBankAccountScreenState();
}

class _AddBankAccountScreenState extends State<AddBankAccountScreen> {
  final ScrollController _scrollController = ScrollController();

  final TextEditingController _holderNameController =
      TextEditingController(text: 'John Doe');
  final TextEditingController _bankNameController =
      TextEditingController(text: 'Green Valley Bank');
  final TextEditingController _accountNumberController =
      TextEditingController(text: '98765432109754');
  final TextEditingController _confirmAccountController =
      TextEditingController(text: '98765432109754');
  final TextEditingController _ifscCodeController =
      TextEditingController(text: 'GVBK0001234');

  bool _isAccountMismatch = false;

  @override
  void initState() {
    super.initState();
    _confirmAccountController.addListener(_validateAccountNumber);
    _accountNumberController.addListener(_validateAccountNumber);
  }

  void _validateAccountNumber() {
    final acc = _accountNumberController.text.trim();
    final confirm = _confirmAccountController.text.trim();
    if (confirm.isNotEmpty && acc.isNotEmpty && acc != confirm) {
      if (!_isAccountMismatch) {
        setState(() => _isAccountMismatch = true);
      }
    } else {
      if (_isAccountMismatch) {
        setState(() => _isAccountMismatch = false);
      }
    }
  }

  @override
  void dispose() {
    _confirmAccountController.removeListener(_validateAccountNumber);
    _accountNumberController.removeListener(_validateAccountNumber);
    _holderNameController.dispose();
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _confirmAccountController.dispose();
    _ifscCodeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onLinkBankAccount() {
    final holder = _holderNameController.text.trim();
    final bank = _bankNameController.text.trim();
    final acc = _accountNumberController.text.trim();
    final confirm = _confirmAccountController.text.trim();
    final ifsc = _ifscCodeController.text.trim();

    if (holder.isEmpty || bank.isEmpty || acc.isEmpty || ifsc.isEmpty) {
      Get.snackbar(
        'Incomplete Details',
        'Please fill in all bank account fields.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
      );
      return;
    }

    if (acc != confirm) {
      Get.snackbar(
        'Account Mismatch',
        'Account numbers do not match. Please verify.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
      );
      return;
    }

    // Navigate to Account Linked Success Screen
    Get.toNamed(
      AppRoutes.accountLinkedSuccess,
      arguments: {
        'bankName': bank,
        'accountNumber': acc,
        'holderName': holder,
      },
    );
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
        backgroundColor: AppColors.authCreamBg,
        body: Column(
          children: [
            // COMPACT TOP HEADER BAR
            _buildTopHeader(),

            // SCROLLABLE FORM
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 18.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SUBTITLE INSTRUCTION
                    const Text(
                      'Please provide your bank details below to enable seamless payouts for your vendor account.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF475569),
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),

                    AppSpacing.h20,

                    // FIELD 1: Account Holder Name
                    _buildTextField(
                      label: 'Account Holder Name',
                      controller: _holderNameController,
                      hint: 'e.g. John Doe',
                    ),

                    AppSpacing.h16,

                    // FIELD 2: Bank Name
                    _buildTextField(
                      label: 'Bank Name',
                      controller: _bankNameController,
                      hint: 'e.g. Green Valley Bank',
                    ),

                    AppSpacing.h16,

                    // FIELD 3: Account Number
                    _buildTextField(
                      label: 'Account Number',
                      controller: _accountNumberController,
                      hint: 'Enter account number',
                      keyboardType: TextInputType.number,
                    ),

                    AppSpacing.h16,

                    // FIELD 4: Confirm Account Number
                    _buildTextField(
                      label: 'Confirm Account Number',
                      controller: _confirmAccountController,
                      hint: 'Enter account number again',
                      keyboardType: TextInputType.number,
                      hasError: _isAccountMismatch,
                      errorText:
                          _isAccountMismatch ? 'Account number does not match' : null,
                    ),

                    AppSpacing.h16,

                    // FIELD 5: IFSC / Routing Code
                    _buildTextField(
                      label: 'IFSC / Routing Code',
                      controller: _ifscCodeController,
                      hint: 'e.g. GVBK0001234',
                      textCapitalization: TextCapitalization.characters,
                    ),

                    AppSpacing.h32,

                    // LINK BANK ACCOUNT BUTTON
                    _buildLinkButton(),

                    AppSpacing.h32,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Top Header Bar
  // ---------------------------------------------------------------------------
  Widget _buildTopHeader() {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: topPadding + 10,
        bottom: 14.0,
        left: 16.0,
        right: 16.0,
      ),
      decoration: const BoxDecoration(
        color: AppColors.brandGreenDark,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.appBarTitleGold,
                size: 22,
              ),
            ),
          ),
          const Text(
            'MetKart',
            style: TextStyle(
              color: AppColors.appBarTitleGold,
              fontSize: 22.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
          Stack(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.notifications_outlined,
                    color: AppColors.appBarTitleGold,
                    size: 22,
                  ),
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Get.snackbar(
                      'Notifications',
                      'No new notifications.',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: AppColors.brandGreenDark,
                      colorText: Colors.white,
                    );
                  },
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Input Field Helper
  // ---------------------------------------------------------------------------
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.words,
    bool hasError = false,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.authTitleGold,
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14.0),
            border: Border.all(
              color: hasError ? const Color(0xFFEF4444) : const Color(0xFFE2E8F0),
              width: 1.2,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            errorText,
            style: const TextStyle(
              color: Color(0xFFEF4444),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom Button: Link Bank Account
  // ---------------------------------------------------------------------------
  Widget _buildLinkButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _onLinkBankAccount,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brandGreenDark,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0),
          ),
        ),
        child: const Text(
          'Link Bank Account',
          style: TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
