import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/core.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/earnings_controller.dart';

/// Main Earnings screen for MetKart Vendor.
/// Displays:
/// - Compact top header bar with drawer hamburger and gold MetKart logo
/// - Total Balance card with +12.4% indicator and Withdraw Funds button
/// - Monthly Breakdown card with weekly earnings visual bars
/// - Pending Payouts card with Scheduled Deposit and Hold Reserve
/// - Recent Transactions card with credit/debit history and View all
/// - 5-tab Bottom Navigation Bar with Earnings active (index 3)
class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  final EarningsController _controller = Get.find<EarningsController>();
  final int _selectedNavIndex = 3; // Active on Earnings tab

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onWithdrawFunds() {
    Get.toNamed(AppRoutes.withdrawalDetails);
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
        key: _scaffoldKey,
        backgroundColor: AppColors.authCreamBg,
        drawer: _buildDrawer(),
        bottomNavigationBar: _buildBottomNavigationBar(),
        body: Column(
          children: [
            // COMPACT TOP HEADER BAR
            _buildTopHeader(),

            // SCROLLABLE EARNINGS CONTENT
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
                    // 1. TOTAL BALANCE CARD
                    _buildTotalBalanceCard(),

                    AppSpacing.h16,

                    // 2. MONTHLY BREAKDOWN CARD
                    _buildMonthlyBreakdownCard(),

                    AppSpacing.h16,

                    // 3. PENDING PAYOUTS CARD
                    _buildPendingPayoutsCard(),

                    AppSpacing.h16,

                    // 4. RECENT TRANSACTIONS CARD
                    _buildRecentTransactionsCard(),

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
            onTap: () => _scaffoldKey.currentState?.openDrawer(),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.menu_rounded,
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
                      'No new notifications right now.',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: AppColors.brandGreenDark,
                      colorText: Colors.white,
                      duration: const Duration(seconds: 2),
                      margin: const EdgeInsets.all(16),
                      borderRadius: 12,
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
  // Card 1: Total Balance Card
  // ---------------------------------------------------------------------------
  Widget _buildTotalBalanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.0),
        border: Border.all(color: AppColors.cardBorderGold, width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Balance',
                style: TextStyle(
                  color: AppColors.authTitleGold,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFD6EAE0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 18,
                  color: AppColors.brandGreenDark,
                ),
              ),
            ],
          ),
          AppSpacing.h8,

          // Balance Amount
          Obx(
            () => Text(
              '₹${_controller.totalBalance.value.toStringAsFixed(2)}',
              style: const TextStyle(
                color: AppColors.brandGreenDark,
                fontSize: 34.0,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
              ),
            ),
          ),
          AppSpacing.h8,

          // Percentage growth badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            decoration: BoxDecoration(
              color: AppColors.brandGreenLight,
              borderRadius: BorderRadius.circular(14.0),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(
                  Icons.arrow_upward_rounded,
                  size: 13,
                  color: Color(0xFF15803D),
                ),
                SizedBox(width: 4),
                Text(
                  '+12.4% vs last month',
                  style: TextStyle(
                    color: Color(0xFF15803D),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          AppSpacing.h16,

          // Withdraw Funds Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: _onWithdrawFunds,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandGreenDark,
                foregroundColor: Colors.white,
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(23.0),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.payments_outlined, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Withdraw Funds',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 2: Monthly Breakdown Card
  // ---------------------------------------------------------------------------
  Widget _buildMonthlyBreakdownCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(
                Icons.bar_chart_rounded,
                color: AppColors.brandGreenDark,
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                'Monthly Breakdown',
                style: TextStyle(
                  color: AppColors.authTitleGold,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          AppSpacing.h16,

          _buildWeeklyBar('Week 1', 0.65, '₹3,200'),
          const SizedBox(height: 12),
          _buildWeeklyBar('Week 2', 0.90, '₹4,650'),
          const SizedBox(height: 12),
          _buildWeeklyBar('Week 3', 0.45, '₹2,100'),
          const SizedBox(height: 12),
          _buildWeeklyBar('Week 4', 0.88, '₹4,500'),
        ],
      ),
    );
  }

  Widget _buildWeeklyBar(String weekLabel, double fillFactor, String amount) {
    return Row(
      children: [
        SizedBox(
          width: 52,
          child: Text(
            weekLabel,
            style: const TextStyle(
              fontSize: 12.0,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 10,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(5),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: fillFactor.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF2E8555),
                      AppColors.brandGreenDark,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 55,
          child: Text(
            amount,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E293B),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Card 3: Pending Payouts Card
  // ---------------------------------------------------------------------------
  Widget _buildPendingPayoutsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(
                    Icons.schedule_rounded,
                    color: AppColors.brandGreenDark,
                    size: 19,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Pending Payouts',
                    style: TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: () {
                  Get.snackbar(
                    'Payouts',
                    'Displaying upcoming automated cycle deposits.',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: AppColors.brandGreenDark,
                    colorText: Colors.white,
                  );
                },
                child: const Text(
                  'View all',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.h14,

          // Item 1: Scheduled Deposit
          _buildPayoutRow(
            icon: Icons.calendar_today_rounded,
            title: 'Scheduled Deposit',
            subtitle: 'Nov 01 - 07',
            amount: '₹4,250.00',
            amountColor: AppColors.brandGreenDark,
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10.0),
            child: Divider(color: Color(0xFFF1E4C3), height: 1),
          ),

          // Item 2: Hold Reserve
          _buildPayoutRow(
            icon: Icons.lock_clock_rounded,
            title: 'Hold Reserve',
            subtitle: 'Safety buffer, 4.5 - 5%',
            amount: '₹1,445.00',
            amountColor: const Color(0xFF334155),
          ),
        ],
      ),
    );
  }

  Widget _buildPayoutRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
    required Color amountColor,
  }) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFFD6EAE0),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Icon(icon, color: AppColors.brandGreenDark, size: 18),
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
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            color: amountColor,
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Card 4: Recent Transactions Card
  // ---------------------------------------------------------------------------
  Widget _buildRecentTransactionsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(
                    Icons.history_rounded,
                    color: AppColors.brandGreenDark,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Recent Transactions',
                    style: TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: () {
                  Get.snackbar('All Transactions', 'Loaded full ledger records.');
                },
                child: const Text(
                  'View all',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.h14,

          Obx(
            () => ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _controller.transactions.length,
              separatorBuilder: (context, index) => const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Divider(color: Color(0xFFF1F5F9), height: 1),
              ),
              itemBuilder: (context, index) {
                final tx = _controller.transactions[index];
                return Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: tx.isCredit
                            ? const Color(0xFFD6EAE0)
                            : const Color(0xFFFEE2E2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        tx.icon,
                        size: 18,
                        color: tx.isCredit
                            ? AppColors.brandGreenDark
                            : const Color(0xFFDC2626),
                      ),
                    ),
                    AppSpacing.w12,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tx.title,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13.0,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            tx.subtitle,
                            style: const TextStyle(
                              color: AppColors.textTertiary,
                              fontSize: 11.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      tx.amount,
                      style: TextStyle(
                        color: tx.isCredit
                            ? const Color(0xFF15803D)
                            : AppColors.ratingText,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          AppSpacing.h14,

          Center(
            child: TextButton(
              onPressed: () {
                Get.snackbar('Ledger', 'All historical payouts retrieved.');
              },
              child: const Text(
                'Load More Transactions',
                style: TextStyle(
                  color: AppColors.brandGreenDark,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom Navigation Bar
  // ---------------------------------------------------------------------------
  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE2E8F0), width: 1.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: BottomNavigationBar(
          currentIndex: _selectedNavIndex,
          onTap: (index) {
            if (index == 0) {
              Get.offAllNamed(AppRoutes.dashboard);
            } else if (index == 1) {
              Get.offAllNamed(AppRoutes.orders);
            } else if (index == 2) {
              Get.offAllNamed(AppRoutes.inventory);
            } else if (index == 3) {
              // already on earnings
            } else if (index == 4) {
              _scaffoldKey.currentState?.openDrawer();
            }
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.brandGreenDark,
          unselectedItemColor: const Color(0xFF94A3B8),
          selectedLabelStyle: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w800,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
          ),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              activeIcon: Icon(Icons.receipt_long_rounded),
              label: 'Orders',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2_outlined),
              activeIcon: Icon(Icons.inventory_2_rounded),
              label: 'Inventory',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              activeIcon: Icon(Icons.account_balance_wallet_rounded),
              label: 'Earnings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SIDE DRAWER
  // ---------------------------------------------------------------------------
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: const BoxDecoration(
                color: AppColors.brandGreenDark,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white24,
                    ),
                    child: const Icon(
                      Icons.storefront_rounded,
                      color: AppColors.appBarTitleGold,
                      size: 26,
                    ),
                  ),
                  AppSpacing.w14,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'GreenLife Market',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.0,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Vendor ID: #MK-9281',
                        style: TextStyle(
                          color: AppColors.appBarTitleGold,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AppSpacing.h16,
            ListTile(
              leading: const Icon(Icons.dashboard_outlined),
              title: const Text('Dashboard'),
              onTap: () {
                Get.back();
                Get.offAllNamed(AppRoutes.dashboard);
              },
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: const Text('Orders'),
              onTap: () {
                Get.back();
                Get.offAllNamed(AppRoutes.orders);
              },
            ),
            ListTile(
              leading: const Icon(Icons.inventory_2_outlined),
              title: const Text('Inventory'),
              onTap: () {
                Get.back();
                Get.offAllNamed(AppRoutes.inventory);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.account_balance_wallet_rounded,
                color: AppColors.brandGreenDark,
              ),
              title: const Text(
                'Earnings',
                style: TextStyle(
                  color: AppColors.brandGreenDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
              onTap: () => Get.back(),
            ),
            ListTile(
              leading: const Icon(Icons.store_mall_directory_outlined),
              title: const Text('Register Another Business'),
              onTap: () {
                Get.back();
                Get.toNamed(AppRoutes.startJourney);
              },
            ),
            ListTile(
              leading: const Icon(Icons.help_outline_rounded),
              title: const Text('Help & Partner Support'),
              onTap: () {
                Get.back();
                Get.snackbar(
                  'Partner Support',
                  'Contact MetKart Partner Support at ${AppConstants.supportEmail} or call ${AppConstants.supportPhone}',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            ),
            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout_rounded, color: Color(0xFFEF4444)),
              title: const Text('Log Out', style: TextStyle(color: Color(0xFFEF4444))),
              onTap: () {
                Get.back();
                Get.offAllNamed(AppRoutes.startJourney);
              },
            ),
            AppSpacing.h12,
          ],
        ),
      ),
    );
  }
}

