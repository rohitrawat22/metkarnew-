import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/core.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/dashboard_controller.dart';
import '../../domain/models/dashboard_models.dart';

/// Main Vendor Operations Dashboard matching the provided design.
class MainDashboardScreen extends StatefulWidget {
  const MainDashboardScreen({super.key});

  @override
  State<MainDashboardScreen> createState() => _MainDashboardScreenState();
}

class _MainDashboardScreenState extends State<MainDashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  final DashboardController _controller = Get.find<DashboardController>();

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
        body: SingleChildScrollView(
          controller: _scrollController,
          physics: const ClampingScrollPhysics(),
          child: Column(
            children: [
              // 1. TOP GREEN HEADER WITH EMBEDDED VENDOR CARD
              _buildTopGreenHeader(),

              AppSpacing.h16,

              // 2. SPECIAL ACHIEVEMENT UNLOCK CARD
              _buildAchievementCard(),

              AppSpacing.h16,

              // 3. 4 METRIC KPI CARDS
              _buildMetricCards(),

              AppSpacing.h20,

              // 4. VENDOR HUB (Category Quick Actions)
              _buildVendorHub(),

              AppSpacing.h20,

              // 5. RECENT ACTIVITY & NOTIFICATIONS
              _buildRecentActivity(),

              AppSpacing.h20,

              // 6. ECO IMPACT CARD
              _buildEcoImpactCard(),

              AppSpacing.h16,

              // 7. SUMMER ORGANIC DRIVE BANNER
              _buildSummerCampaignCard(),

              AppSpacing.h32,
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNavigationBar(),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SECTION 1: Top Green Header & Vendor Card
  // ---------------------------------------------------------------------------
  Widget _buildTopGreenHeader() {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.brandGreenDark,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(30.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(height: topPadding + 10),

          // Header Navigation Row: Hamburger | MetKart | Notifications
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                            'You have 3 unread vendor notifications.',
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
          ),

          AppSpacing.h16,

          // Embedded Vendor Profile Card
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 20.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.0),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row: Online Toggle Pill
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(
                        () => StoreStatusToggle(
                          isOnline: _controller.isOnline.value,
                          onChanged: _controller.toggleOnline,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 4.0,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.ratingBadgeBg,
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 13,
                              color: AppColors.ratingStarGold,
                            ),
                            SizedBox(width: 3),
                            Text(
                              '4.9 Rating',
                              style: TextStyle(
                                color: AppColors.ratingText,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  AppSpacing.h12,

                  // Vendor Greeting & Verified Badge
                  const Text(
                    'Welcome back, Aman',
                    style: TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 18.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),

                  AppSpacing.h4,

                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: AppColors.activeDotGreen,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'Verified Vendor • Andheri Hub',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  AppSpacing.h14,

                  // Action Button: + Add Product
                  SizedBox(
                    height: 40,
                    child: ElevatedButton.icon(
                      onPressed: _controller.openQuickActionsSheet,
                      icon: const Icon(
                        Icons.add_circle_outline_rounded,
                        size: 17,
                      ),
                      label: const Text(
                        'Add Product',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.brandGreenDark,
                        foregroundColor: Colors.white,
                        elevation: 1,
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                      ),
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
  // SECTION 2: Special Achievement Unlock Card
  // ---------------------------------------------------------------------------
  Widget _buildAchievementCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: const Color(0xFF164E2E),
          borderRadius: BorderRadius.circular(18.0),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Circular Sprout Badge
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFDE68A),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.local_florist_rounded,
                      color: Color(0xFFB45309),
                      size: 22,
                    ),
                  ),
                ),
                AppSpacing.w12,
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Special Achievement Unlock!',
                        style: TextStyle(
                          color: AppColors.appBarTitleGold,
                          fontSize: 14.0,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Complete 25 scrap pickups to win a certification and an exclusive badge set.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11.5,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            AppSpacing.h12,
            ClipRRect(
              borderRadius: BorderRadius.circular(6.0),
              child: const LinearProgressIndicator(
                value: 18 / 25,
                minHeight: 6.0,
                backgroundColor: Colors.white24,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.appBarTitleGold,
                ),
              ),
            ),
            AppSpacing.h6,
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                '18 / 25 COMPLETED (72%)',
                style: TextStyle(
                  color: AppColors.appBarTitleGold,
                  fontSize: 10.0,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SECTION 3: 4 Metric KPI Cards (Full Width Stacked Vertically)
  // ---------------------------------------------------------------------------
  Widget _buildMetricCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: _controller.kpis.map((kpi) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14.0),
            child: _buildKpiCard(kpi),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildKpiCard(DashboardKpiModel kpi) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (kpi.route != null) {
          Get.offAllNamed(kpi.route!);
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 16.0),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  kpi.title,
                  style: const TextStyle(
                    color: Color(0xFF8C7B5C),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: AppColors.brandGreenDark,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      kpi.icon,
                      size: 20,
                      color: AppColors.appBarTitleGold,
                    ),
                  ),
                ),
              ],
            ),
            AppSpacing.h4,
            Text(
              kpi.value,
              style: const TextStyle(
                color: AppColors.brandGreenDark,
                fontSize: 30.0,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.2,
              ),
            ),
            AppSpacing.h6,
            Row(
              children: [
                if (kpi.indicatorType == KpiIndicatorType.bullet) ...[
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: kpi.indicatorColor,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(1.5),
                    ),
                  ),
                  AppSpacing.w6,
                ] else if (kpi.indicatorType == KpiIndicatorType.trendUp) ...[
                  const Icon(
                    Icons.trending_up_rounded,
                    size: 16,
                    color: AppColors.activeDotGreen,
                  ),
                  AppSpacing.w4,
                ] else if (kpi.indicatorType == KpiIndicatorType.trophy) ...[
                  const Icon(
                    Icons.emoji_events_rounded,
                    size: 16,
                    color: AppColors.ratingText,
                  ),
                  AppSpacing.w4,
                ],
                Text(
                  kpi.subtext,
                  style: TextStyle(
                    color: kpi.indicatorColor,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w700,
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
  // SECTION 4: Vendor Hub
  // ---------------------------------------------------------------------------
  Widget _buildVendorHub() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Vendor Hub',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 17.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          AppSpacing.h12,
          Row(
            children: _controller.hubCategories.asMap().entries.map((entry) {
              final isLast = entry.key == _controller.hubCategories.length - 1;
              final cat = entry.value;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: isLast ? 0.0 : 12.0),
                  child: _buildVendorHubCard(
                    title: cat.title,
                    icon: cat.icon,
                    onTap: () => Get.toNamed(cat.route),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildVendorHubCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 108,
        decoration: BoxDecoration(
          color: const Color(0xFFD6EAE0),
          borderRadius: BorderRadius.circular(18.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.brandGreenDark,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 22,
                color: AppColors.appBarTitleGold,
              ),
            ),
            AppSpacing.h8,
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.brandGreenDark,
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SECTION 5: Recent Activity & Notifications
  // ---------------------------------------------------------------------------
  Widget _buildRecentActivity() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Activity & Notifications',
                style: TextStyle(
                  color: AppColors.authTitleGold,
                  fontSize: 16.0,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
              GestureDetector(
                onTap: _controller.viewAllActivities,
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: Color(0xFF8C7B5C),
                    fontSize: 12.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.h12,
          Container(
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
              children: [
                for (int i = 0; i < _controller.activities.length; i++) ...[
                  _buildActivityTile(_controller.activities[i]),
                  if (i < _controller.activities.length - 1)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.0),
                      child: Divider(color: Color(0xFFF1F5F9), height: 1),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTile(DashboardActivityModel activity) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: activity.iconBg,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(activity.icon, size: 20, color: activity.iconColor),
          ),
        ),
        AppSpacing.w12,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                activity.title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13.0,
                  fontWeight: FontWeight.w800,
                ),
              ),
              AppSpacing.h4,
              Text(
                activity.subtitle,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.0,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        AppSpacing.w8,
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              activity.trailingTop,
              style: TextStyle(
                color: activity.trailingTopColor ?? AppColors.brandGreenDark,
                fontSize: 13.0,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              activity.trailingBottom,
              style: TextStyle(
                color: activity.trailingBottomColor ?? const Color(0xFF94A3B8),
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // SECTION 6: Eco Impact Card
  // ---------------------------------------------------------------------------
  Widget _buildEcoImpactCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18.0),
        decoration: BoxDecoration(
          color: const Color(0xFF14532D),
          borderRadius: BorderRadius.circular(20.0),
          boxShadow: const [
            BoxShadow(
              color: Color(0x18000000),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.eco_rounded,
                  color: AppColors.appBarTitleGold,
                  size: 20,
                ),
                SizedBox(width: 8),
                Text(
                  'Eco Impact',
                  style: TextStyle(
                    color: AppColors.appBarTitleGold,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            AppSpacing.h14,
            const Text(
              'CARBON OFFSET',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
            AppSpacing.h4,
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  _controller.ecoImpact.co2Value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34.0,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _controller.ecoImpact.co2Unit,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            AppSpacing.h14,
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 8.0,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.monetization_on_rounded,
                    color: Color(0xFFFDE047),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'ECO POINTS EARNED',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    _controller.ecoImpact.ecoPoints,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16.0,
                      fontWeight: FontWeight.w800,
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

  // ---------------------------------------------------------------------------
  // SECTION 7: Summer Organic Drive Campaign
  // ---------------------------------------------------------------------------
  Widget _buildSummerCampaignCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Color(0xFFF59E0B),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.campaign_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
            AppSpacing.w12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Summer Organic Drive',
                    style: TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Boost your visibility by opting into eco-friendly zero-waste packaging programs this summer.',
                    style: TextStyle(
                      color: Color(0xFF475569),
                      fontSize: 11.5,
                      height: 1.35,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Learn More →',
                    style: TextStyle(
                      color: AppColors.brandGreenDark,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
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

  // ---------------------------------------------------------------------------
  // SECTION 8: Bottom Navigation Bar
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
          currentIndex: 0,
          onTap: (index) {
            if (index == 0) {
              // already on home screen
            } else if (index == 1) {
              Get.offAllNamed(AppRoutes.orders);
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
              label: 'Products',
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
            decoration: const BoxDecoration(
              color: AppColors.brandGreenDark,
            ),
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
                AppSpacing.w14,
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
                    Icons.inventory_2_outlined,
                    color: AppColors.brandGreenDark,
                  ),
                  title: const Text('Inventory & Product Catalog'),
                  onTap: () {
                    Get.back();
                    Get.toNamed(AppRoutes.inventory);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.receipt_long_outlined,
                    color: AppColors.brandGreenDark,
                  ),
                  title: const Text('Orders Management'),
                  onTap: () {
                    Get.back();
                    Get.offAllNamed(AppRoutes.orders);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: AppColors.brandGreenDark,
                  ),
                  title: const Text('Earnings & Payouts'),
                  onTap: () {
                    Get.back();
                    Get.offAllNamed(AppRoutes.earnings);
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
                ListTile(
                  leading: const Icon(
                    Icons.verified_outlined,
                    color: AppColors.brandGreenDark,
                  ),
                  title: const Text('KYC & Verification Status'),
                  onTap: () {
                    Get.back();
                    Get.toNamed(AppRoutes.scrapVendorPartner);
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(
                    Icons.help_outline_rounded,
                    color: AppColors.textSecondary,
                  ),
                  title: const Text('Help & Partner Support'),
                  onTap: () {
                    Get.back();
                    _controller.openSupport();
                  },
                ),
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
                    Get.offAllNamed(AppRoutes.startJourney);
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
