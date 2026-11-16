import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../routes/app_routes.dart';

/// Item in the incoming new order.
class NewOrderItemData {
  final String qty;
  final String title;
  final String category;
  final String price;

  const NewOrderItemData({
    required this.qty,
    required this.title,
    required this.category,
    required this.price,
  });
}

/// Screen representing "detail new order description" from vendor mockup.
/// Shows:
/// - Compact MetKart top header bar in brand green with gold accents
/// - Order title ("New Order #ORD-8821")
/// - Estimated Earnings card with green item count badge
/// - Customer profile card (Elena Rostova, rating, distance)
/// - Detailed order item list with quantity chips and categories
/// - Prep Time estimate banner (15-20 mins) & detailed earnings breakdown
/// - Dual action bottom bar: Reject and Accept Order
class NewOrderDetailScreen extends StatefulWidget {
  const NewOrderDetailScreen({super.key});

  @override
  State<NewOrderDetailScreen> createState() => _NewOrderDetailScreenState();
}

class _NewOrderDetailScreenState extends State<NewOrderDetailScreen> {
  final ScrollController _scrollController = ScrollController();

  String _orderId = '#ORD-8821';
  String _customerName = 'Elena Rostova';
  String _customerRating = '4.9';
  String _customerDistance = '2.4 km away';
  String _estimatedEarnings = '₹319';
  String _prepTime = '15 - 20 mins';

  final List<NewOrderItemData> _orderItems = const [
    NewOrderItemData(
      qty: 'x2',
      title: 'Organic Avocados',
      category: 'Fresh Produce',
      price: '₹100',
    ),
    NewOrderItemData(
      qty: 'x1',
      title: 'Almond Milk 1L',
      category: 'Dairy Alternative',
      price: '₹57',
    ),
    NewOrderItemData(
      qty: 'x1',
      title: 'Fresh Sourdough Bread',
      category: 'Bakery',
      price: '₹60',
    ),
    NewOrderItemData(
      qty: 'x1',
      title: 'Local Honey 250g',
      category: 'Pantry',
      price: '₹140',
    ),
  ];

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Map) {
      if (args['orderId'] != null) _orderId = args['orderId'];
      if (args['customerName'] != null) _customerName = args['customerName'];
      if (args['customerRating'] != null) {
        _customerRating = args['customerRating'];
      }
      if (args['customerDistance'] != null) {
        _customerDistance = args['customerDistance'];
      }
      if (args['estimatedEarnings'] != null) {
        _estimatedEarnings = args['estimatedEarnings'];
      }
      if (args['prepTime'] != null) _prepTime = args['prepTime'];
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onRejectOrder() {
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
                  'Decline Order?',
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
            const SizedBox(height: 8),
            Text(
              'Please select a reason for declining $_orderId:',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 16),
            ...[
              'Item(s) currently out of stock',
              'Store kitchen at full capacity',
              'Store closing soon',
              'Unable to fulfill delivery time',
            ].map(
              (reason) => InkWell(
                onTap: () {
                  Get.back(); // close sheet
                  Get.back(result: {'action': 'rejected', 'orderId': _orderId});
                  Get.snackbar(
                    'Order Declined',
                    'Order $_orderId was declined ($reason).',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: const Color(0xFFDC2626),
                    colorText: Colors.white,
                    duration: const Duration(seconds: 2),
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11.0),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.radio_button_off_rounded,
                        size: 20,
                        color: Color(0xFF94A3B8),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          reason,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF334155),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _onAcceptOrder() {
    Get.snackbar(
      'Order Accepted!',
      'Order $_orderId accepted. Now moved to preparation phase.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.brandGreenDark,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );

    // Transition to the Order Prepared Detail screen
    Get.offNamed(
      AppRoutes.orderPreparedDetail,
      arguments: {
        'orderId': _orderId,
        'customerName': _customerName,
        'customerAddress': '2.4 km away • Greenfield eco-zone',
        'placedTime': 'Just now',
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
                    // ORDER TITLE
                    _buildOrderTitle(),

                    AppSpacing.h16,

                    // CARD 1: ESTIMATED EARNINGS
                    _buildEstimatedEarningsCard(),

                    AppSpacing.h16,

                    // CARD 2: CUSTOMER PROFILE
                    _buildCustomerCard(),

                    AppSpacing.h16,

                    // CARD 3: ORDER ITEMS LIST
                    _buildOrderItemsCard(),

                    AppSpacing.h16,

                    // CARD 4: PREP TIME & EARNINGS BREAKDOWN
                    _buildEarningsBreakdownCard(),

                    AppSpacing.h24,

                    // BOTTOM ACTION BUTTONS: REJECT & ACCEPT ORDER
                    _buildBottomActionButtons(),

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
                      'No new notifications at this time.',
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
  // Order Title Header
  // ---------------------------------------------------------------------------
  Widget _buildOrderTitle() {
    return Text(
      'New Order $_orderId',
      style: const TextStyle(
        color: AppColors.authTitleGold,
        fontSize: 20.0,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.2,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 1: Estimated Earnings
  // ---------------------------------------------------------------------------
  Widget _buildEstimatedEarningsCard() {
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
          // Subtitle label
          const Text(
            'ESTIMATED EARNINGS',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),

          // Big Amount
          Text(
            _estimatedEarnings,
            style: const TextStyle(
              color: AppColors.brandGreenDark,
              fontSize: 38.0,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 10),

          // Green Pill Badge: 4 items
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 5.0),
            decoration: BoxDecoration(
              color: const Color(0xFFD6EAE0),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.shopping_bag_outlined,
                  size: 15,
                  color: AppColors.brandGreenDark,
                ),
                const SizedBox(width: 6),
                Text(
                  '${_orderItems.length} items',
                  style: const TextStyle(
                    color: AppColors.brandGreenDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 2: Customer Profile
  // ---------------------------------------------------------------------------
  Widget _buildCustomerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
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
          // Circular Avatar
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE2BA6D), width: 2),
              color: const Color(0xFFF4EFE6),
            ),
            child: ClipOval(
              child: Image.network(
                'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=150&q=80',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.person_rounded,
                  color: AppColors.brandGreenDark,
                  size: 28,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _customerName,
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 15,
                      color: Color(0xFFE2AA28),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      _customerRating,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF475569),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      '•',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.location_on_outlined,
                      size: 13,
                      color: Color(0xFF64748B),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      _customerDistance,
                      style: const TextStyle(
                        fontSize: 12.0,
                        color: Color(0xFF64748B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 3: Order Items List
  // ---------------------------------------------------------------------------
  Widget _buildOrderItemsCard() {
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
          const Text(
            'Order Items',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _orderItems.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = _orderItems[index];
              return Row(
                children: [
                  // Quantity Badge Chip (e.g. x2, x1)
                  Container(
                    width: 32,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: const Color(0xFFE2E8F0),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      item.qty,
                      style: const TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Name & Category
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            color: AppColors.authTitleGold,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.category,
                          style: const TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Price
                  Text(
                    item.price,
                    style: const TextStyle(
                      color: AppColors.brandGreenDark,
                      fontSize: 14.0,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 4: Prep Time & Earnings Breakdown
  // ---------------------------------------------------------------------------
  Widget _buildEarningsBreakdownCard() {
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
          // Prep Time Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 12.0,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF6EE),
              borderRadius: BorderRadius.circular(14.0),
              border: Border.all(
                color: const Color(0xFFFFEDD5),
                width: 1.0,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.timer_outlined,
                  color: AppColors.brandGreenDark,
                  size: 22,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'PREP TIME ESTIMATE',
                      style: TextStyle(
                        color: AppColors.authTitleGold,
                        fontSize: 10.0,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _prepTime,
                      style: const TextStyle(
                        color: AppColors.brandGreenDark,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          AppSpacing.h16,

          // Earnings Breakdown Title
          const Text(
            'Earnings Breakdown',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
            ),
          ),

          AppSpacing.h12,

          _buildBreakdownRow('Subtotal', '₹357'),
          const SizedBox(height: 8),
          _buildBreakdownRow('Tax', '₹28'),
          const SizedBox(height: 8),
          _buildBreakdownRow('Platform Fee', '-₹10'),

          AppSpacing.h14,

          const Divider(color: Color(0xFFF1E4C3), thickness: 1.0),

          AppSpacing.h10,

          // Net Earnings Highlight
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'NET EARNINGS',
                style: TextStyle(
                  color: AppColors.brandGreenDark,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
              Text(
                '₹319',
                style: TextStyle(
                  color: AppColors.brandGreenDark,
                  fontSize: 22.0,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 13.0,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom Action Buttons: Reject | Accept Order
  // ---------------------------------------------------------------------------
  Widget _buildBottomActionButtons() {
    return Row(
      children: [
        // Reject Button
        Expanded(
          flex: 1,
          child: SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: _onRejectOrder,
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFF8FAFC),
                foregroundColor: const Color(0xFF475569),
                side: const BorderSide(
                  color: Color(0xFFCBD5E1),
                  width: 1.2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
              child: const Text(
                'Reject',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 14),

        // Accept Order Button
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _onAcceptOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandGreenDark,
                foregroundColor: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
              child: const Text(
                'Accept Order',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
