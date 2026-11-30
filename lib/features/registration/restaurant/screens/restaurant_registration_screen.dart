// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/registration/shopkeeper/screens/shopkeeper_registration_screen.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../routes/app_routes.dart';
import '../../common/widgets/registration_header_bar.dart';
import '../controllers/restaurant_controller.dart';

/// Restaurant registration: pick the service type loaded from
/// GET /api/admin/vendor/shoptype/by-business/{businessTypeId}?isActive=true
///
/// Usage:
///   Get.to(() => RestaurantRegistrationScreen(businessTypeId: id));
/// or leave the constructor empty and navigate with
///   arguments: {'businessTypeId': id}
class RestaurantRegistrationScreen extends StatefulWidget {
  final String? businessTypeId;

  const RestaurantRegistrationScreen({super.key, this.businessTypeId});

  @override
  State<RestaurantRegistrationScreen> createState() =>
      _RestaurantRegistrationScreenState();
}

class _RestaurantRegistrationScreenState
    extends State<RestaurantRegistrationScreen> {
  final ScrollController _scrollController = ScrollController();
  late final String _businessTypeId;
  late final ShopTypeController _controller;

  static const List<String> _requiredDocuments = [
    'FSSAI License / Registration*',
    'PAN Card (Owner/Business)*',
    'GST / Local Trade License',
    'Restaurant Menu Card & Outlet Photos',
    'Bank Account Details & Cancelled Cheque',
  ];

  @override
  void initState() {
    super.initState();

    // 1. constructor value, 2. Get.arguments fallback, 3. empty
    final args = Get.arguments;
    _businessTypeId =
        widget.businessTypeId ??
        (args is Map ? args['businessTypeId']?.toString() : null) ??
        '';

    // One controller per business type id
    _controller = Get.put(
      ShopTypeController(_businessTypeId),
      tag: _businessTypeId,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    if (Get.isRegistered<ShopTypeController>(tag: _businessTypeId)) {
      Get.delete<ShopTypeController>(tag: _businessTypeId);
    }
    super.dispose();
  }

  /// Picks an icon from the service name when the API has no icon image.
  IconData _fallbackIconFor(ShopTypeModel type) {
    final k = type.key;
    if (k.contains('deliver') || k.contains('cloud') || k.contains('kitchen')) {
      return Icons.two_wheeler_rounded;
    }
    if (k.contains('street') || k.contains('cafe') || k.contains('stall')) {
      return Icons.storefront_rounded;
    }
    return Icons.restaurant;
  }

  /// Select the service and continue to the restaurant information step.
  void _onRegisterNow(ShopTypeModel option) {
    _controller.selectShopType(option);

    final rc = RestaurantController.ensure();
    if (_businessTypeId.isNotEmpty) {
      rc.businessTypeId.value = _businessTypeId;
    }
    if (option.id != null) {
      rc.shopTypeId.value = option.id!;
    }
    if (option.name != null) {
      rc.selectedShopTypeName.value = option.name!;
    }

    Get.toNamed(
      AppRoutes.restaurantInformation,
      arguments: {
        'businessTypeId': _businessTypeId,
        'businessTypeName': _controller.businessType.value?.name,
        'shopTypeId': option.id,
        'shopTypeName': option.name,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = RegistrationHeaderBar.getHeight(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // 1. SCROLLABLE CONTENT (pull down to refresh)
            RefreshIndicator(
              color: AppColors.brandGreenDark,
              edgeOffset: headerHeight,
              onRefresh: _controller.fetchShopTypes,
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(
                  parent: ClampingScrollPhysics(),
                ),
                child: Column(
                  children: [
                    SizedBox(height: headerHeight + 14.0),

                    // White Content Body
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'Required Documents for\nRestaurant',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.authTitleGold,
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                              letterSpacing: 0.2,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Please keep these handy before starting',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 12.5,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          const SizedBox(height: 20),

                          _buildChecklistBox(),

                          const SizedBox(height: 28),

                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'SELECT THE SERVICE YOU WANT TO REGISTER FOR',
                              style: TextStyle(
                                color: Color(0xFF475569),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Service cards from API (loading / error / empty / list)
                          Obx(() {
                            final loading = _controller.isLoading.value;
                            final error = _controller.errorMessage.value;
                            final types = _controller.shopTypes;
                            final selectedId =
                                _controller.selectedShopType.value?.id;

                            if (loading && types.isEmpty) {
                              return _buildLoadingState();
                            }
                            if (error.isNotEmpty && types.isEmpty) {
                              return _buildErrorState(error);
                            }
                            if (types.isEmpty) return _buildEmptyState();

                            return Column(
                              children: types.map((option) {
                                final isSelected =
                                    selectedId != null &&
                                    selectedId == option.id;
                                return _buildServiceCard(option, isSelected);
                              }).toList(),
                            );
                          }),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. GREEN APP BAR (no step badge)
            const RegistrationHeaderBar(title: 'Restaurant Registration'),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Required documents checklist
  // ---------------------------------------------------------------------------
  Widget _buildChecklistBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _requiredDocuments.map((item) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: AppColors.brandGreenDark,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.check, size: 13, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    style: const TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Service card
  // ---------------------------------------------------------------------------
  Widget _buildServiceCard(ShopTypeModel option, bool isSelected) {
    final iconUrl = option.iconFullUrl(ShopTypeController.baseUrl);
    final subtitle = option.displaySubtitle;

    return GestureDetector(
      onTap: () => _controller.selectShopType(option),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: isSelected
                ? AppColors.brandGreenDark
                : const Color(0xFFE2E8F0),
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? const Color(0x141B5E39)
                  : const Color(0x08000000),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Icon and Title
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F5E9),
                    shape: BoxShape.circle,
                  ),
                  child: iconUrl.isEmpty
                      ? _fallbackIconWidget(option)
                      : Image.network(
                          iconUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              _fallbackIconWidget(option),
                        ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.displayName,
                        style: const TextStyle(
                          color: AppColors.authTitleGold,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                          letterSpacing: 0.2,
                        ),
                      ),
                      if (subtitle.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Action Button: REGISTER NOW
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _onRegisterNow(option),
                borderRadius: BorderRadius.circular(10.0),
                child: Container(
                  width: double.infinity,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.brandGreenDark.withValues(alpha: 0.04)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                    border: Border.all(
                      color: AppColors.brandGreenDark,
                      width: 1.4,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'REGISTER NOW',
                      style: TextStyle(
                        color: AppColors.brandGreenDark,
                        fontSize: 13.0,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fallbackIconWidget(ShopTypeModel type) {
    return Center(
      child: Icon(
        _fallbackIconFor(type),
        color: AppColors.brandGreenDark,
        size: 22,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // States
  // ---------------------------------------------------------------------------
  Widget _buildLoadingState() {
    return const SizedBox(
      width: double.infinity,
      height: 180,
      child: Center(
        child: CircularProgressIndicator(color: AppColors.brandGreenDark),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28.0),
      child: Column(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            size: 46,
            color: Color(0xFF94A3B8),
          ),
          const SizedBox(height: 12),
          const Text(
            'Could not load services',
            style: TextStyle(
              fontSize: 15.0,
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
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _controller.fetchShopTypes,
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

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28.0),
      child: Column(
        children: [
          const Icon(
            Icons.restaurant_outlined,
            size: 46,
            color: Color(0xFF94A3B8),
          ),
          const SizedBox(height: 12),
          const Text(
            'No services available',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'There are no active service types for this business yet.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.0, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: _controller.fetchShopTypes,
            child: const Text('Refresh'),
          ),
        ],
      ),
    );
  }
}
