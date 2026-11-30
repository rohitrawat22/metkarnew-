import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/core.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/inventory_controller.dart';

/// Inventory Screen matching the provided MetKart Vendor design.
/// Products are loaded from the API (/api/vendor/products) via InventoryController.
class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  final InventoryController _controller = Get.find<InventoryController>();

  final int _selectedNavIndex = 2; // Active on Products/Inventory tab

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Auth headers for image requests (vendor image routes are protected).
  /// TODO: return your real token, e.g. {'Authorization': 'Bearer $token'}
  Map<String, String> get _imageHeaders => const {};

  Future<void> _onEditProduct(ProductModel product) async {
    final result = await Get.toNamed(AppRoutes.editProduct, arguments: product);
    if (result == true || result is ProductModel) {
      _controller.fetchProducts();
    }
  }

  Future<void> _onAddNewProduct() async {
    final result = await Get.toNamed(AppRoutes.addProduct);
    if (result != null) {
      _controller.fetchProducts();
    }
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
        floatingActionButton: _buildFab(),
        body: Column(
          children: [
            // 1. TOP GREEN HEADER BAR
            _buildTopGreenHeader(),

            // 2. SCROLLABLE CONTENT (Search + Categories + Title + Cards)
            Expanded(
              child: RefreshIndicator(
                color: AppColors.brandGreenDark,
                onRefresh: _controller.fetchProducts,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: ClampingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSpacing.h16,

                      // Search Bar
                      _buildSearchBar(),

                      AppSpacing.h12,

                      // Category chips (built from API data)
                      _buildCategoryChips(),

                      AppSpacing.h12,

                      // Section Heading: Inventory
                      Obx(
                        () => Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Inventory',
                              style: TextStyle(
                                color: AppColors.authTitleGold,
                                fontSize: 18.0,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.2,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 4.0,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD6EAE0),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Text(
                                '${_controller.filteredProducts.length} Items',
                                style: const TextStyle(
                                  color: AppColors.brandGreenDark,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      AppSpacing.h14,

                      // Product Cards List (loading / error / empty / data)
                      Obx(() {
                        final loading = _controller.isLoading.value;
                        final error = _controller.errorMessage.value;
                        RxBool hasProducts =
                            _controller.products.isNotEmpty.obs;
                        final filtered = _controller.filteredProducts;

                        if (loading && !hasProducts.value) {
                          return _buildLoadingState();
                        }
                        if (error.isNotEmpty && !hasProducts.value) {
                          return _buildErrorState(error);
                        }
                        if (filtered.isEmpty) {
                          return _buildEmptyState(hasProducts: hasProducts);
                        }
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 16.0),
                          itemBuilder: (context, index) {
                            return _buildProductCard(filtered[index]);
                          },
                        );
                      }),

                      const SizedBox(height: 80.0), // Padding above bottom nav
                    ],
                  ),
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
  // Top Green Header matching Dashboard
  // ---------------------------------------------------------------------------
  Widget _buildTopGreenHeader() {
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
                      'You have 2 stock alerts and 1 price reminder.',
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
  // Search Bar
  // ---------------------------------------------------------------------------
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: AppColors.border, width: 1.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _controller.searchController,
        decoration: InputDecoration(
          hintText: 'Search products by name or category...',
          hintStyle: const TextStyle(
            color: AppColors.textTertiary,
            fontSize: 13.0,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.brandGreenDark,
            size: 22,
          ),
          suffixIcon: Obx(
            () => _controller.searchQuery.value.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear_rounded, size: 18),
                    onPressed: () {
                      _controller.searchController.clear();
                    },
                  )
                : const SizedBox.shrink(),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 12.0,
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Category Chips
  // ---------------------------------------------------------------------------
  Widget _buildCategoryChips() {
    return Obx(() {
      final cats = _controller.categories;
      final selected = _controller.selectedCategory.value;

      // Only "All" exists -> nothing to filter by
      if (cats.length <= 1) return const SizedBox.shrink();

      return SizedBox(
        height: 36,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: cats.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final cat = cats[index];
            final isSelected = cat == selected;
            return GestureDetector(
              onTap: () => _controller.setCategory(cat),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.brandGreenDark : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.brandGreenDark
                        : AppColors.border,
                  ),
                ),
                child: Text(
                  cat,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : AppColors.brandGreenDark,
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Product Card matching mockup design
  // ---------------------------------------------------------------------------
  Widget _buildProductCard(ProductModel product) {
    final imageUrl = product.coverImageUrl(InventoryController.baseUrl);
    final description = product.displayDescription;
    final weight = product.displayWeight;

    return GestureDetector(
      onTap: () => _onEditProduct(product),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14.0),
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
            // 1. PRODUCT IMAGE (safe when images is null/empty)
            ClipRRect(
              borderRadius: BorderRadius.circular(14.0),
              child: Stack(
                children: [
                  Container(
                    height: 155.0,
                    width: double.infinity,
                    color: const Color(0xFFF8FAFC),
                    child: imageUrl.isEmpty
                        ? _buildImagePlaceholder()
                        : Image.network(
                            imageUrl,
                            headers: _imageHeaders,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return const Center(
                                child: SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.brandGreenDark,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) =>
                                _buildImagePlaceholder(),
                          ),
                  ),
                  if (product.isDraft)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF59E0B),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'DRAFT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            AppSpacing.h12,

            // 2. PRODUCT TITLE
            Text(
              product.displayTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.authTitleGold,
                fontSize: 15.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.2,
              ),
            ),

            const SizedBox(height: 4),

            // 3. PRODUCT DESCRIPTION
            if (description.isNotEmpty)
              Text(
                description,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  height: 1.35,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

            if (weight.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                '${product.displayCategory} • $weight',
                style: const TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],

            AppSpacing.h10,

            // 4. BOTTOM ROW: Stock & Price on Left, Edit Button on Right
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.stockText,
                      style: const TextStyle(
                        color: AppColors.ratingText,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      product.displayPrice,
                      style: const TextStyle(
                        color: AppColors.brandGreenDark,
                        fontSize: 20.0,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => _onEditProduct(product),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border, width: 1.0),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.mode_edit_outline_rounded,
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
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: const Color(0xFFE2E8F0),
      child: const Center(
        child: Icon(Icons.image_outlined, size: 44, color: Color(0xFF94A3B8)),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Loading State
  // ---------------------------------------------------------------------------
  Widget _buildLoadingState() {
    return const SizedBox(
      width: double.infinity,
      height: 240,
      child: Center(
        child: CircularProgressIndicator(color: AppColors.brandGreenDark),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Error State
  // ---------------------------------------------------------------------------
  Widget _buildErrorState(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
      child: Column(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            size: 48,
            color: Color(0xFF94A3B8),
          ),
          AppSpacing.h12,
          const Text(
            'Could not load products',
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.0,
              color: AppColors.textSecondary,
            ),
          ),
          AppSpacing.h16,
          ElevatedButton.icon(
            onPressed: _controller.fetchProducts,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.brandGreenDark,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Empty State (no products yet, or search/filter yields nothing)
  // ---------------------------------------------------------------------------
  Widget _buildEmptyState({required RxBool hasProducts}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: const BoxDecoration(
              color: AppColors.brandGreenLight,
              shape: BoxShape.circle,
            ),
            child: Icon(
              hasProducts.value
                  ? Icons.search_off_rounded
                  : Icons.inventory_2_outlined,
              size: 34,
              color: AppColors.brandGreenDark,
            ),
          ),
          AppSpacing.h16,
          Text(
            hasProducts.value
                ? 'No matching products found'
                : 'No products yet',
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Obx(
            () => Text(
              hasProducts.value
                  ? (_controller.searchQuery.value.isNotEmpty
                        ? 'Try adjusting your search query for "${_controller.searchQuery.value}".'
                        : 'No products in this category.')
                  : 'Tap the + button to add your first product.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.0,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          if (hasProducts.value) ...[
            AppSpacing.h16,
            ElevatedButton(
              onPressed: () {
                _controller.searchController.clear();
                _controller.setCategory('All');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandGreenDark,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
              child: const Text('Clear Filters'),
            ),
          ],
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Floating Action Button
  // ---------------------------------------------------------------------------
  Widget _buildFab() {
    return FloatingActionButton(
      onPressed: _onAddNewProduct,
      backgroundColor: AppColors.brandGreenDark,
      foregroundColor: AppColors.appBarTitleGold,
      elevation: 3,
      shape: const CircleBorder(),
      child: const Icon(Icons.add_rounded, size: 28),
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
              Get.offAllNamed(AppRoutes.orders);
            } else if (index == 2) {
              // already on inventory screen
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
                    Get.snackbar(
                      'Partner Support',
                      'Contact MetKart Partner Support at ${AppConstants.supportEmail} or call ${AppConstants.supportPhone}',
                      snackPosition: SnackPosition.BOTTOM,
                    );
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
