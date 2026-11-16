import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';

class BankAccountModel {
  final String id;
  final String bankName;
  final String accountNumber;
  final bool isPrimary;

  const BankAccountModel({
    required this.id,
    required this.bankName,
    required this.accountNumber,
    this.isPrimary = false,
  });
}

/// Screen allowing vendor to choose a payout bank account.
/// Represents "Select Bank A..." from mockup.
class SelectBankAccountScreen extends StatefulWidget {
  const SelectBankAccountScreen({super.key});

  @override
  State<SelectBankAccountScreen> createState() =>
      _SelectBankAccountScreenState();
}

class _SelectBankAccountScreenState extends State<SelectBankAccountScreen> {
  final ScrollController _scrollController = ScrollController();

  late List<BankAccountModel> _accounts;
  String _selectedId = 'acc_1';

  @override
  void initState() {
    super.initState();
    _accounts = [
      const BankAccountModel(
        id: 'acc_1',
        bankName: 'Chase Checking',
        accountNumber: '•••• 8412',
        isPrimary: true,
      ),
      const BankAccountModel(
        id: 'acc_2',
        bankName: 'Wells Fargo Savings',
        accountNumber: '•••• 1234',
        isPrimary: false,
      ),
    ];

    final args = Get.arguments;
    if (args is Map && args['currentBank'] != null) {
      final match = _accounts.firstWhereOrNull(
        (a) => a.bankName == args['currentBank'],
      );
      if (match != null) {
        _selectedId = match.id;
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onAddNewAccount() async {
    final newAccount = await Get.toNamed(AppRoutes.addBankAccount);
    if (newAccount is Map) {
      final String bankName = newAccount['bankName'] ?? 'New Bank';
      final String accNum = newAccount['accountNumber'] ?? '•••• 9999';
      final masked = accNum.length > 4
          ? '•••• ${accNum.substring(accNum.length - 4)}'
          : accNum;

      setState(() {
        final created = BankAccountModel(
          id: 'acc_${DateTime.now().millisecondsSinceEpoch}',
          bankName: bankName,
          accountNumber: masked,
          isPrimary: false,
        );
        _accounts.add(created);
        _selectedId = created.id;
      });
    }
  }

  void _onConfirmSelection() {
    final selected = _accounts.firstWhere(
      (a) => a.id == _selectedId,
      orElse: () => _accounts.first,
    );

    Get.back(result: {
      'bankName': selected.bankName,
      'accountNumber': selected.accountNumber,
      'isPrimary': selected.isPrimary,
    });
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
                  vertical: 18.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SUBTITLE INSTRUCTION
                    const Text(
                      'Choose a bank account for your vendor payouts and transactions.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF475569),
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),

                    AppSpacing.h20,

                    // ACCOUNT LIST CARDS
                    ..._accounts.map((acc) => _buildAccountCard(acc)),

                    AppSpacing.h14,

                    // + ADD NEW ACCOUNT BUTTON
                    _buildAddNewAccountButton(),

                    AppSpacing.h32,

                    // CONFIRM SELECTION BUTTON
                    _buildConfirmButton(),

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
  // Account Card
  // ---------------------------------------------------------------------------
  Widget _buildAccountCard(BankAccountModel acc) {
    final isSelected = acc.id == _selectedId;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14.0),
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedId = acc.id;
          });
        },
        borderRadius: BorderRadius.circular(20.0),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.0),
            border: Border.all(
              color: isSelected
                  ? AppColors.brandGreenDark
                  : const Color(0xFFF1E4C3),
              width: isSelected ? 1.8 : 1.2,
            ),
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
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFD6EAE0)
                      : const Color(0xFFF1F5F9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.account_balance_rounded,
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : const Color(0xFF64748B),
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
                          acc.bankName,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        if (acc.isPrimary) ...[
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
                      acc.accountNumber,
                      style: const TextStyle(
                        fontSize: 12.0,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                isSelected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isSelected
                    ? AppColors.brandGreenDark
                    : const Color(0xFFCBD5E1),
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // + Add New Account Button
  // ---------------------------------------------------------------------------
  Widget _buildAddNewAccountButton() {
    return InkWell(
      onTap: _onAddNewAccount,
      borderRadius: BorderRadius.circular(20.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(
            color: const Color(0xFFCBD5E1),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.add_rounded,
              color: AppColors.brandGreenDark,
              size: 20,
            ),
            SizedBox(width: 6),
            Text(
              'Add New Account',
              style: TextStyle(
                color: AppColors.brandGreenDark,
                fontSize: 14.0,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Confirm Selection Button
  // ---------------------------------------------------------------------------
  Widget _buildConfirmButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _onConfirmSelection,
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
              'Confirm Selection',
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
