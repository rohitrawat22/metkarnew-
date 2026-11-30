import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/core.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/orders_controller.dart';

/// Orders Screen matching MetKart Vendor design.
class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  final OrdersController _controller = Get.find<OrdersController>();

  final int _selectedNavIndex = 1; // Active on Orders tab

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
        backgroundColor: const Color(0xFFF9F9FB),
        drawer: _buildDrawer(),
        body: Column(
          children: [
            // 1. TOP GREEN APP BAR
            _buildTopHeader(),

            // 2. SCROLLABLE ORDERS CONTENT
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSpacing.h16,

                    // TOP CARD: Orders Heading & Store Status Toggle
                    _buildTopOrdersCard(),

                    AppSpacing.h16,

                    // FILTER TABS: Pending (3) | In Progress | Completed
                    _buildFilterTabsRow(),

                    AppSpacing.h16,

                    // ORDER CARDS LIST
                    Obx(() {
                      final filtered = _controller.filteredOrders;
                      if (filtered.isEmpty) {
                        return _buildEmptyState();
                      }
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: 16.0),
                        itemBuilder: (context, index) {
                          final order = filtered[index];
                          if (order.status == OrderFilterStatus.inProgress &&
                              order.preparingSubtitle != null) {
                            return _buildPreparingOrderCard(order);
                          }
                          return _buildOrderCard(order);
                        },
                      );
                    }),

                    const SizedBox(height: 40.0),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: _buildBottomNavigationBar(),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Top Green Header matching other screens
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
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24.0)),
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
                size: 24,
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
                      'You have 2 pending order requests.',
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
  // Top Card: Orders Heading & Store Status Toggle
  // ---------------------------------------------------------------------------
  Widget _buildTopOrdersCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: AppColors.cardBorderGold, width: 1.2),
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
            'Orders',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 20.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            'Manage incoming requests and active deliveries.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12.0),
          ),
          AppSpacing.h14,
          Center(
            child: Obx(
              () => StoreStatusToggle(
                isOnline: _controller.isStoreOnline.value,
                onChanged: _controller.toggleStoreOnline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Filter Tabs: Pending (3) | In Progress | Completed
  // ---------------------------------------------------------------------------
  Widget _buildFilterTabsRow() {
    return Obx(
      () => Row(
        children: [
          // Tab 1: Pending (3)
          _buildFilterTab(
            title: 'Pending',
            badgeCount: _controller.pendingCount,
            status: OrderFilterStatus.pending,
          ),
          AppSpacing.w8,
          // Tab 2: In Progress
          _buildFilterTab(
            title: 'In Progress',
            badgeCount: _controller.inProgressCount > 0
                ? _controller.inProgressCount
                : null,
            status: OrderFilterStatus.inProgress,
          ),
          AppSpacing.w8,
          // Tab 3: Completed
          _buildFilterTab(
            title: 'Completed',
            badgeCount: _controller.completedCount > 0
                ? _controller.completedCount
                : null,
            status: OrderFilterStatus.completed,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTab({
    required String title,
    int? badgeCount,
    required OrderFilterStatus status,
  }) {
    final isSelected = _controller.selectedFilter.value == status;

    return GestureDetector(
      onTap: () => _controller.setFilter(status),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFEF3C7) : Colors.transparent,
          borderRadius: BorderRadius.circular(20.0),
          border: isSelected
              ? Border.all(color: const Color(0xFFFDE68A), width: 1.0)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                color: isSelected
                    ? const Color(0xFFB45309)
                    : AppColors.textSecondary,
                fontSize: 12.0,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
            if (badgeCount != null) ...[
              AppSpacing.w6,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : const Color(0xFF94A3B8),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$badgeCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10.0,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Standard Order Card (Elena Rostova, Marcus Thorne)
  // ---------------------------------------------------------------------------
  Widget _buildOrderCard(OrderEntity order) {
    return GestureDetector(
      onTap: () => _controller.acceptOrder(order),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: AppColors.cardBorderGold, width: 1.2),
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
            // Row 1: Order ID + Customer Name + Price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.orderId,
                      style: const TextStyle(
                        color: Color(0xFF8C7B5C),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      order.customerName,
                      style: const TextStyle(
                        color: AppColors.authTitleGold,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 13,
                          color: AppColors.ratingStarGold,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          order.ratingOrBadge,
                          style: TextStyle(
                            color: order.isRating
                                ? AppColors.brandGreenDark
                                : AppColors.ratingText,
                            fontSize: 11.0,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      order.totalPrice,
                      style: const TextStyle(
                        color: AppColors.brandGreenDark,
                        fontSize: 18.0,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      '${order.itemCount} items',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            AppSpacing.h12,

            // Ordered Items snippet
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Column(
                children: [
                  ...order.items.take(2).map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              color: Color(0xFF475569),
                              fontSize: 12.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            item.price,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 12.0,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  if (order.items.length > 2) ...[
                    AppSpacing.h4,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '+ ${order.items.length - 2} more items',
                        style: const TextStyle(
                          color: Color(0xFF94A3B8),
                          fontSize: 11.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            AppSpacing.h14,

            // Row 3: Action Buttons (Reject | Accept Order)
            if (order.status == OrderFilterStatus.pending)
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: SizedBox(
                      height: 40,
                      child: OutlinedButton(
                        onPressed: () => _controller.rejectOrder(order),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textSecondary,
                          side: const BorderSide(color: Color(0xFFCBD5E1)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                        ),
                        child: const Text(
                          'Reject',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  AppSpacing.w12,
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () => _controller.acceptOrder(order),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brandGreenDark,
                          foregroundColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                        ),
                        child: const Text(
                          'Accept Order',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            else if (order.status == OrderFilterStatus.completed)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: const Center(
                  child: Text(
                    '✓ Order Completed & Dispatched',
                    style: TextStyle(
                      color: Color(0xFF15803D),
                      fontSize: 12.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Preparing In-Progress Card (Sarah Jenkins)
  // ---------------------------------------------------------------------------
  Widget _buildPreparingOrderCard(OrderEntity order) {
    return GestureDetector(
      onTap: () => _controller.markAsPrepared(order),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: const Color(0xFFBBF7D0), width: 1.4),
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 3.0,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.brandGreenDark,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: const Text(
                    'Preparing...',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10.0,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                AppSpacing.w8,
                Text(
                  order.orderId,
                  style: const TextStyle(
                    color: Color(0xFF8C7B5C),
                    fontSize: 11.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              order.customerName,
              style: const TextStyle(
                color: AppColors.authTitleGold,
                fontSize: 16.0,
                fontWeight: FontWeight.w800,
              ),
            ),
            AppSpacing.h4,
            Text(
              order.preparingSubtitle ?? '',
              style: const TextStyle(
                color: Color(0xFF475569),
                fontSize: 11.5,
                height: 1.35,
              ),
            ),
            AppSpacing.h14,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order.totalPrice,
                  style: const TextStyle(
                    color: AppColors.brandGreenDark,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(
                  height: 38,
                  child: ElevatedButton(
                    onPressed: () => _controller.markAsPrepared(order),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brandGreenDark,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                    ),
                    child: const Text(
                      'Mark as Prepared',
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Empty State for Orders
  // ---------------------------------------------------------------------------
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40.0),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              size: 28,
              color: Color(0xFF94A3B8),
            ),
          ),
          AppSpacing.h12,
          const Text(
            'No orders in this category',
            style: TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w700,
              color: Color(0xFF475569),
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
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0), width: 1.0)),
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
              // already on orders
            } else if (index == 2) {
              Get.offAllNamed(AppRoutes.inventory);
            } else if (index == 3) {
              Get.offAllNamed(AppRoutes.earnings);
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
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 20,
              bottom: 20,
              left: 20,
              right: 20,
            ),
            decoration: const BoxDecoration(color: AppColors.brandGreenDark),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.person_rounded,
                      size: 28,
                      color: AppColors.brandGreenDark,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Aman Sharma',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'ID: #MK-VN-2024-9912',
                        style: TextStyle(
                          color: AppColors.appBarTitleGold,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.dashboard_outlined,
                    color: AppColors.brandGreenDark,
                  ),
                  title: const Text('Vendor Dashboard'),
                  onTap: () {
                    Get.back();
                    Get.offAllNamed(AppRoutes.dashboard);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.inventory_2_outlined,
                    color: AppColors.brandGreenDark,
                  ),
                  title: const Text('Inventory & Products'),
                  onTap: () {
                    Get.back();
                    Get.offAllNamed(AppRoutes.inventory);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.store_mall_directory_outlined,
                    color: AppColors.brandGreenDark,
                  ),
                  title: const Text('Register Another Business'),
                  onTap: () {
                    Get.back();
                    Get.toNamed(AppRoutes.startJourney);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.security_rounded,
                    color: AppColors.brandGreenDark,
                  ),
                  title: const Text('Franchise Deposit & Security'),
                  onTap: () {
                    Get.back();
                    Get.toNamed(AppRoutes.scrapVendorDeposit);
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(
                    Icons.logout_rounded,
                    color: Color(0xFFEF4444),
                  ),
                  title: const Text(
                    'Log Out',
                    style: TextStyle(color: Color(0xFFEF4444)),
                  ),
                  onTap: () {
                    Get.back();
                    Get.offAllNamed(AppRoutes.splash);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
