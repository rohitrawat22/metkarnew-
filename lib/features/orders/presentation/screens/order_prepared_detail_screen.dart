import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

/// Screen for order detail in preparing state ("mark as prepared detail page").
class OrderPreparedDetailScreen extends StatefulWidget {
  const OrderPreparedDetailScreen({super.key});

  @override
  State<OrderPreparedDetailScreen> createState() =>
      _OrderPreparedDetailScreenState();
}

class _OrderPreparedDetailScreenState extends State<OrderPreparedDetailScreen> {
  final ScrollController _scrollController = ScrollController();

  String _orderId = '#8829';
  String _customerName = 'Sarah Jenkins';
  String _customerAddress = '123 Eco Way, Greenfield';
  String _placedTime = 'Oct 24, 2023 at 10:42 AM';

  @override
  void initState() {
    super.initState();
    // Accept arguments if provided
    final args = Get.arguments;
    if (args is Map) {
      if (args['orderId'] != null) _orderId = args['orderId'];
      if (args['customerName'] != null) _customerName = args['customerName'];
      if (args['customerAddress'] != null) {
        _customerAddress = args['customerAddress'];
      }
      if (args['placedTime'] != null) _placedTime = args['placedTime'];
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onMarkAsPrepared() {
    Get.back(result: true);
    Get.snackbar(
      'Order Prepared',
      'Order $_orderId has been marked ready for driver pickup.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.brandGreenDark,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void _onContactDriver() {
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
                  'Assigned Eco-Driver',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.brandGreenDark,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            AppSpacing.h12,
            ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFFD6EAE0),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.electric_scooter_rounded,
                  color: AppColors.brandGreenDark,
                ),
              ),
              title: const Text(
                'David Kumar',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: const Text('Eco Delivery Van • ETA 6 mins'),
              trailing: IconButton(
                icon: const Icon(Icons.phone_rounded,
                    color: AppColors.brandGreenDark),
                onPressed: () {
                  Get.back();
                  Get.snackbar('Calling Driver', 'Connecting to David Kumar...');
                },
              ),
            ),
            AppSpacing.h16,
          ],
        ),
      ),
    );
  }

  void _onPrintReceipt() {
    Get.snackbar(
      'Printing Receipt',
      'Receipt for order $_orderId sent to MetKart wireless printer.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF475569),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  void _onChatCustomer() {
    Get.snackbar(
      'Customer Chat',
      'Opening live chat with $_customerName...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.brandGreenDark,
      colorText: Colors.white,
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
        backgroundColor: const Color(0xFFF9F9FB),
        body: Column(
          children: [
            // 1. TOP BRAND GREEN HEADER BAR
            _buildTopHeader(),

            // 2. SCROLLABLE CONTENT
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSpacing.h16,

                    // Order Title & Status Header
                    _buildOrderHeader(),

                    AppSpacing.h16,

                    // CARD 1: Customer Details
                    _buildCustomerDetailsCard(),

                    AppSpacing.h16,

                    // CARD 2: Order Items
                    _buildOrderItemsCard(),

                    AppSpacing.h16,

                    // ACTIONS: Contact Driver | Print Receipt
                    _buildQuickActionButtons(),

                    AppSpacing.h16,

                    // CARD 3: Payment Summary
                    _buildPaymentSummaryCard(),

                    AppSpacing.h16,

                    // CARD 4: Timeline
                    _buildTimelineCard(),

                    AppSpacing.h24,

                    // BOTTOM BUTTON: Mark As Prepared
                    _buildBottomButton(),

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
                    size: 20,
                  ),
                  onPressed: () {
                    Get.snackbar(
                      'Notifications',
                      'No new notifications.',
                      snackPosition: SnackPosition.BOTTOM,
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
                    color: Color(0xFFF59E0B),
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
  // Order Title & Status Header
  // ---------------------------------------------------------------------------
  Widget _buildOrderHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order $_orderId',
          style: const TextStyle(
            color: AppColors.authTitleGold,
            fontSize: 18.0,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          'Placed on $_placedTime',
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 12.0,
          ),
        ),
        AppSpacing.h8,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
          decoration: BoxDecoration(
            color: AppColors.brandGreenDark,
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.restaurant_rounded,
                size: 13,
                color: Colors.white,
              ),
              SizedBox(width: 4),
              Text(
                'Preparing',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11.0,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Card 1: Customer Details
  // ---------------------------------------------------------------------------
  Widget _buildCustomerDetailsCard() {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Customer Details',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          AppSpacing.h12,
          Row(
            children: [
              // Avatar
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFFE2E8F0),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.person_rounded,
                    color: AppColors.brandGreenDark,
                    size: 26,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _customerName,
                      style: const TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_rounded,
                          size: 13,
                          color: Color(0xFF64748B),
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            _customerAddress,
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 11.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Chat icon button
              GestureDetector(
                onTap: _onChatCustomer,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10.0),
                    border: Border.all(
                      color: const Color(0xFFE2E8F0),
                      width: 1.0,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: 18,
                      color: AppColors.brandGreenDark,
                    ),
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
  // Card 2: Order Items
  // ---------------------------------------------------------------------------
  Widget _buildOrderItemsCard() {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Items',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          AppSpacing.h12,

          // Item 1: Organic Produce Box
          _buildItemRow(
            title: 'Organic Produce Box',
            qty: 'Qty: 1',
            price: '₹45.00',
            icon: Icons.inventory_2_outlined,
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Color(0xFFF1F5F9), height: 1),
          ),

          // Item 2: Artisanal Honey
          _buildItemRow(
            title: 'Artisanal Honey',
            qty: 'Qty: 2',
            price: '₹24.00',
            icon: Icons.bakery_dining_outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildItemRow({
    required String title,
    required String qty,
    required String price,
    required IconData icon,
  }) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFD6EAE0),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Center(
            child: Icon(
              icon,
              color: AppColors.brandGreenDark,
              size: 24,
            ),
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
                  color: AppColors.authTitleGold,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                qty,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Text(
          price,
          style: const TextStyle(
            color: AppColors.brandGreenDark,
            fontSize: 14.5,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Quick Action Buttons: Contact Driver | Print Receipt
  // ---------------------------------------------------------------------------
  Widget _buildQuickActionButtons() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 44,
            child: ElevatedButton.icon(
              onPressed: _onContactDriver,
              icon: const Icon(
                Icons.local_shipping_outlined,
                size: 18,
                color: Colors.white,
              ),
              label: const Text(
                'Contact Driver',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandGreenDark,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22.0),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 44,
            child: OutlinedButton.icon(
              onPressed: _onPrintReceipt,
              icon: const Icon(
                Icons.print_outlined,
                size: 18,
                color: Color(0xFF1E293B),
              ),
              label: const Text(
                'Print Receipt',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1E293B),
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF1E293B), width: 1.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22.0),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Card 3: Payment Summary
  // ---------------------------------------------------------------------------
  Widget _buildPaymentSummaryCard() {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Summary',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          AppSpacing.h12,
          _buildSummaryRow('Subtotal', '₹690'),
          const SizedBox(height: 6),
          _buildSummaryRow('Platform Fee (5%)', '₹30'),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Color(0xFFF1F5F9), height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Total Earnings',
                style: TextStyle(
                  color: AppColors.authTitleGold,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '₹660',
                style: TextStyle(
                  color: AppColors.brandGreenDark,
                  fontSize: 17.0,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Card 4: Timeline
  // ---------------------------------------------------------------------------
  Widget _buildTimelineCard() {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Timeline',
            style: TextStyle(
              color: AppColors.brandGreenDark,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
            ),
          ),
          AppSpacing.h14,
          _buildTimelineStep(
            title: 'Order Placed',
            subtitle: '10:42 AM',
            isDone: true,
            isCurrent: false,
            showLine: true,
          ),
          _buildTimelineStep(
            title: 'Confirmed',
            subtitle: '10:45 AM',
            isDone: true,
            isCurrent: false,
            showLine: true,
          ),
          _buildTimelineStep(
            title: 'Preparing',
            subtitle: 'In progress...',
            isDone: false,
            isCurrent: true,
            showLine: true,
          ),
          _buildTimelineStep(
            title: 'Ready for Pickup',
            subtitle: '',
            isDone: false,
            isCurrent: false,
            showLine: false,
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep({
    required String title,
    required String subtitle,
    required bool isDone,
    required bool isCurrent,
    required bool showLine,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: isDone
                    ? AppColors.brandGreenDark
                    : isCurrent
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFFE2E8F0),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: isDone
                    ? const Icon(Icons.check, size: 12, color: Colors.white)
                    : isCurrent
                        ? Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
              ),
            ),
            if (showLine)
              Container(
                width: 2,
                height: 24,
                color: isDone
                    ? AppColors.brandGreenDark
                    : const Color(0xFFE2E8F0),
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isDone || isCurrent
                      ? AppColors.authTitleGold
                      : const Color(0xFF94A3B8),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 10.5,
                  ),
                ),
              ],
              const SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom Button: Mark As Prepared
  // ---------------------------------------------------------------------------
  Widget _buildBottomButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _onMarkAsPrepared,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brandGreenDark,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
          ),
        ),
        child: const Text(
          'Mark As Prepared',
          style: TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
