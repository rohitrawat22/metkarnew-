import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../routes/app_routes.dart';

enum KpiIndicatorType { bullet, trendUp, trophy }

/// Model representing a single Key Performance Indicator (KPI) metric card.
class DashboardKpiModel {
  final String title;
  final String value;
  final String subtext;
  final IconData icon;
  final KpiIndicatorType indicatorType;
  final Color indicatorColor;
  final String? route;

  const DashboardKpiModel({
    required this.title,
    required this.value,
    required this.subtext,
    required this.icon,
    required this.indicatorType,
    required this.indicatorColor,
    this.route,
  });

  static const List<DashboardKpiModel> mockKpis = [
    DashboardKpiModel(
      title: "TODAY'S ORDERS",
      value: '18',
      subtext: '5 new today',
      icon: Icons.storefront_rounded,
      indicatorType: KpiIndicatorType.bullet,
      indicatorColor: AppColors.activeDotGreen,
      route: AppRoutes.orders,
    ),
    DashboardKpiModel(
      title: 'PENDING ORDERS',
      value: '6',
      subtext: 'Awaiting processing',
      icon: Icons.assignment_outlined,
      indicatorType: KpiIndicatorType.bullet,
      indicatorColor: Color(0xFFD97706),
      route: AppRoutes.orders,
    ),
    DashboardKpiModel(
      title: 'TOTAL REVENUE',
      value: '₹40,850',
      subtext: '+12.5% this month',
      icon: Icons.currency_rupee_rounded,
      indicatorType: KpiIndicatorType.trendUp,
      indicatorColor: AppColors.activeDotGreen,
      route: AppRoutes.earnings,
    ),
    DashboardKpiModel(
      title: 'WALLET BALANCE',
      value: '₹85,000',
      subtext: '2nd Place • Leaderboard',
      icon: Icons.account_balance_wallet_outlined,
      indicatorType: KpiIndicatorType.trophy,
      indicatorColor: AppColors.ratingText,
      route: AppRoutes.earnings,
    ),
  ];
}

/// Model representing a category shortcut tile in the Vendor Hub.
class VendorHubCategoryModel {
  final String title;
  final IconData icon;
  final String route;

  const VendorHubCategoryModel({
    required this.title,
    required this.icon,
    required this.route,
  });

  static const List<VendorHubCategoryModel> mockCategories = [
    VendorHubCategoryModel(
      title: 'Food\nRetail',
      icon: Icons.restaurant_rounded,
      route: AppRoutes.restaurantInformation,
    ),
    VendorHubCategoryModel(
      title: 'Mechanic\nServices',
      icon: Icons.build_rounded,
      route: AppRoutes.mechanicServiceMenu,
    ),
    VendorHubCategoryModel(
      title: 'Scrap\nBooking',
      icon: Icons.recycling_rounded,
      route: AppRoutes.scrapVendorInquiry,
    ),
  ];
}

/// Model representing a recent operational activity or notification event.
class DashboardActivityModel {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String trailingTop;
  final String trailingBottom;
  final Color? trailingTopColor;
  final Color? trailingBottomColor;

  const DashboardActivityModel({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.trailingTop,
    required this.trailingBottom,
    this.trailingTopColor,
    this.trailingBottomColor,
  });

  static const List<DashboardActivityModel> mockActivities = [
    DashboardActivityModel(
      icon: Icons.inventory_2_rounded,
      iconBg: Color(0xFFD6EAE0),
      iconColor: AppColors.brandGreenDark,
      title: 'Order #MB192 Confirmed',
      subtitle: 'Organic Broccoli & Oats (2.5 kg)\n10:45 AM • In Transit',
      trailingTop: '₹249',
      trailingBottom: 'PAID',
      trailingBottomColor: AppColors.activeDotGreen,
    ),
    DashboardActivityModel(
      icon: Icons.recycling_rounded,
      iconBg: AppColors.brandGreenDark,
      iconColor: Colors.white,
      title: 'New Scrap Booking',
      subtitle: 'Doorstep pickup requested\n12:15 PM • Scheduled',
      trailingTop: '50',
      trailingBottom: 'kg',
    ),
    DashboardActivityModel(
      icon: Icons.star_rounded,
      iconBg: Color(0xFFD6EAE0),
      iconColor: AppColors.brandGreenDark,
      title: 'New 5-Star Review',
      subtitle: '“Extremely quick delivery & fresh items!”',
      trailingTop: '+50',
      trailingBottom: 'POINTS • 1h ago',
      trailingTopColor: AppColors.ratingText,
    ),
  ];
}

/// Model holding sustainability and eco-points metrics.
class EcoImpactData {
  final String co2Value;
  final String co2Unit;
  final String ecoPoints;
  final String targetProgressText;
  final double progressPercent;

  const EcoImpactData({
    required this.co2Value,
    required this.co2Unit,
    required this.ecoPoints,
    required this.targetProgressText,
    required this.progressPercent,
  });

  static const EcoImpactData mockData = EcoImpactData(
    co2Value: '124',
    co2Unit: 'kg CO₂e',
    ecoPoints: '4,250',
    targetProgressText: '18 / 25 COMPLETED (72%)',
    progressPercent: 18 / 25,
  );
}
