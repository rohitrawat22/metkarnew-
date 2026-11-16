import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../routes/app_routes.dart';
import '../domain/models/dashboard_models.dart';

/// GetX controller managing vendor dashboard state, store availability, and operations data.
class DashboardController extends GetxController {
  final RxBool isOnline = true.obs;
  final RxInt selectedNavIndex = 0.obs;

  // Domain Mock Data (separated from presentation layer)
  final List<DashboardKpiModel> kpis = DashboardKpiModel.mockKpis;
  final List<VendorHubCategoryModel> hubCategories = VendorHubCategoryModel.mockCategories;
  final List<DashboardActivityModel> activities = DashboardActivityModel.mockActivities;
  final EcoImpactData ecoImpact = EcoImpactData.mockData;

  @override
  void onInit() {
    super.onInit();
    selectedNavIndex.value = 0;
  }

  void toggleOnline(bool val) {
    isOnline.value = val;
    Get.snackbar(
      isOnline.value ? 'Store Opened' : 'Store Closed',
      isOnline.value
          ? 'You are now online and will receive live customer orders.'
          : 'Store is temporarily offline. No new orders will be dispatched.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor:
          isOnline.value ? AppColors.brandGreenDark : const Color(0xFF64748B),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void changeNavIndex(int index) {
    selectedNavIndex.value = index;
    if (index == 0) {
      Get.offAllNamed(AppRoutes.dashboard);
    } else if (index == 1) {
      Get.offAllNamed(AppRoutes.orders);
    } else if (index == 2) {
      Get.offAllNamed(AppRoutes.inventory);
    } else if (index == 3) {
      Get.offAllNamed(AppRoutes.earnings);
    }
  }

  void openQuickActionsSheet() {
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
                  'Quick Action',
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
            const SizedBox(height: 12),
            _buildActionItem(
              icon: Icons.inventory_2_outlined,
              title: 'Add New Catalog Product',
              subtitle: 'List grocery, auto part, or retail commodity',
              onTap: () {
                Get.back();
                Get.toNamed(AppRoutes.addProduct);
              },
            ),
            _buildActionItem(
              icon: Icons.recycling_rounded,
              title: 'Post Daily Scrap Buyback Rates',
              subtitle: 'Update paper, iron, copper benchmark rates',
              onTap: () {
                Get.back();
                Get.snackbar('Scrap Rates', 'Daily price index updated.');
              },
            ),
            _buildActionItem(
              icon: Icons.handyman_outlined,
              title: 'Offer Auto Service Package',
              subtitle: 'Add car wash, oil change, battery diagnostics',
              onTap: () {
                Get.back();
                Get.snackbar('Service Menu', 'Service package added.');
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void viewAllActivities() {
    Get.snackbar(
      'Activity History',
      'Displaying complete order activity log.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void openSupport() {
    Get.snackbar(
      'Partner Support',
      'Contact MetKart Partner Support at ${AppConstants.supportEmail} or call ${AppConstants.supportPhone}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Widget _buildActionItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4.0),
      leading: Container(
        width: 42,
        height: 42,
        decoration: const BoxDecoration(
          color: Color(0xFFE8F5E9),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.brandGreenDark, size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1E293B),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
      onTap: onTap,
    );
  }
}
