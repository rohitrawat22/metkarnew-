import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';

/// Screen for entering withdrawal amount and choosing payout destination.
/// Represents "Withdrawal D..." from vendor mockup.
class WithdrawalDetailsScreen extends StatefulWidget {
  const WithdrawalDetailsScreen({super.key});

  @override
  State<WithdrawalDetailsScreen> createState() =>
      _WithdrawalDetailsScreenState();
}

class _WithdrawalDetailsScreenState extends State<WithdrawalDetailsScreen> {
  final TextEditingController _amountController =
      TextEditingController(text: '4,250.00');
  final ScrollController _scrollController = ScrollController();

  final double _availableBalance = 4250.00;

  String _destinationBankName = 'Chase Checking';
  String _destinationAccountNumber = '•••• 8412';
  bool _isDestinationPrimary = true;

  @override
  void dispose() {
    _amountController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSelectPreset(String value) {
    setState(() {
      if (value == 'Max All') {
        _amountController.text = _availableBalance.toStringAsFixed(2);
      } else {
        _amountController.text = value.replaceAll('₹', '').replaceAll(',', '');
      }
    });
  }

  void _onChangeDestination() async {
    final result = await Get.toNamed(
      AppRoutes.selectBankAccount,
      arguments: {
        'currentBank': _destinationBankName,
        'currentAccount': _destinationAccountNumber,
      },
    );

    if (result is Map) {
      setState(() {
        if (result['bankName'] != null) {
          _destinationBankName = result['bankName'];
        }
        if (result['accountNumber'] != null) {
          _destinationAccountNumber = result['accountNumber'];
        }
        if (result['isPrimary'] != null) {
          _isDestinationPrimary = result['isPrimary'];
        }
      });
    }
  }

  void _onConfirmWithdrawal() {
    final amountText = _amountController.text.trim();
    if (amountText.isEmpty) {
      Get.snackbar(
        'Invalid Amount',
        'Please enter a withdrawal amount.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
      );
      return;
    }

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(22.0),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Confirm Withdrawal',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E293B),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Withdrawal Amount',
                          style: TextStyle(color: Color(0xFF64748B))),
                      Text(
                        '₹$amountText',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.brandGreenDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Payout Destination',
                          style: TextStyle(color: Color(0xFF64748B))),
                      Text(
                        '$_destinationBankName ($_destinationAccountNumber)',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Processing Fee',
                          style: TextStyle(color: Color(0xFF64748B))),
                      Text(
                        'FREE (0%)',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF15803D),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AppSpacing.h16,
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Get.back(); // close bottom sheet
                  Get.back(); // navigate back to earnings
                  Get.snackbar(
                    'Payout Initiated',
                    '₹$amountText has been scheduled to $_destinationBankName.',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: AppColors.brandGreenDark,
                    colorText: Colors.white,
                    duration: const Duration(seconds: 3),
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.brandGreenDark,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                ),
                child: const Text(
                  'Confirm & Send',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      isScrollControlled: true,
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

            // SCROLLABLE BODY
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. AVAILABLE BALANCE CARD
                    _buildAvailableBalanceCard(),

                    AppSpacing.h20,

                    // 2. WITHDRAWAL AMOUNT INPUT & PRESETS
                    _buildWithdrawalAmountSection(),

                    AppSpacing.h20,

                    // 3. DESTINATION ACCOUNT CARD
                    _buildDestinationAccountSection(),

                    AppSpacing.h32,

                    // 4. BOTTOM ACTION BUTTON
                    _buildWithdrawButton(),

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
                      'No new payout notifications.',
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
  // Card 1: Available Balance
  // ---------------------------------------------------------------------------
  Widget _buildAvailableBalanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 22.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.0),
        border: Border.all(color: const Color(0xFFF1E4C3), width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Available Balance',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 13.0,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '₹${_availableBalance.toStringAsFixed(2)}',
            style: const TextStyle(
              color: AppColors.brandGreenDark,
              fontSize: 34.0,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Ready for withdrawal',
            style: TextStyle(
              color: Color(0xFF64748B),
              fontSize: 12.0,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Section 2: Withdrawal Amount
  // ---------------------------------------------------------------------------
  Widget _buildWithdrawalAmountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Withdrawal Amount',
          style: TextStyle(
            color: AppColors.authTitleGold,
            fontSize: 15.0,
            fontWeight: FontWeight.w800,
          ),
        ),
        AppSpacing.h10,

        // Input Box
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
          ),
          child: Row(
            children: [
              const Text(
                '₹',
                style: TextStyle(
                  fontSize: 22.0,
                  fontWeight: FontWeight.w800,
                  color: AppColors.brandGreenDark,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  style: const TextStyle(
                    fontSize: 22.0,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E293B),
                  ),
                  decoration: const InputDecoration(
                    hintText: '0.00',
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 12.0),
                  ),
                ),
              ),
            ],
          ),
        ),

        AppSpacing.h12,

        // Quick Preset Chips
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildPresetChip('₹500'),
            _buildPresetChip('₹1,000'),
            _buildPresetChip('₹2,500'),
            _buildPresetChip('Max All'),
          ],
        ),
      ],
    );
  }

  Widget _buildPresetChip(String label) {
    return InkWell(
      onTap: () => _onSelectPreset(label),
      borderRadius: BorderRadius.circular(20.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 7.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: const Color(0xFFE2E8F0), width: 1.0),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF475569),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Section 3: Destination Account
  // ---------------------------------------------------------------------------
  Widget _buildDestinationAccountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Destination Account',
          style: TextStyle(
            color: AppColors.authTitleGold,
            fontSize: 15.0,
            fontWeight: FontWeight.w800,
          ),
        ),
        AppSpacing.h10,

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.0),
            border: Border.all(color: const Color(0xFFF1E4C3), width: 1.2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x06000000),
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFFD6EAE0),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.account_balance_rounded,
                  color: AppColors.brandGreenDark,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          _destinationBankName,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        if (_isDestinationPrimary) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Primary',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF15803D),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _destinationAccountNumber,
                      style: const TextStyle(
                        fontSize: 12.0,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: _onChangeDestination,
                child: const Text(
                  'Change',
                  style: TextStyle(
                    color: AppColors.brandGreenDark,
                    fontSize: 13.0,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),

        AppSpacing.h10,

        // Note row
        Row(
          children: const [
            Icon(
              Icons.info_outline_rounded,
              size: 14,
              color: Color(0xFF94A3B8),
            ),
            SizedBox(width: 6),
            Expanded(
              child: Text(
                'Withdrawals typically take 1-2 business days.',
                style: TextStyle(
                  fontSize: 11.5,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom Action Button
  // ---------------------------------------------------------------------------
  Widget _buildWithdrawButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _onConfirmWithdrawal,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brandGreenDark,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Withdraw Funds',
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}
