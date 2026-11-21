import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/api/dio.client.dart';
import 'package:metkart_vendor/features/api/dio.errro.dart';
import 'package:metkart_vendor/features/api/toast.dart';

// TODO: fix these two imports to match your project paths
// import 'package:metkart_vendor/core/utils/app_toast.dart';
// import 'package:metkart_vendor/features/api/app_dio_error_handler.dart';
import '../../../../routes/app_routes.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

import '../widgets/shopkeeper_header_bar.dart';

// =============================================================================
// MODELS (every field is a nullable String so nothing can crash parsing)
// =============================================================================

/// Converts any JSON value to String? (null stays null, empty string -> null).
String? _toStr(dynamic v) {
  if (v == null) return null;
  final s = v.toString().trim();
  return s.isEmpty ? null : s;
}

/// Joins a base URL and a (possibly Windows-style) relative path.
String _buildUrl(String baseUrl, String? raw) {
  if (raw == null || raw.isEmpty) return '';
  final path = raw.replaceAll('\\', '/');
  if (path.startsWith('http')) return path;
  final cleanBase = baseUrl.endsWith('/')
      ? baseUrl.substring(0, baseUrl.length - 1)
      : baseUrl;
  final cleanPath = path.startsWith('/') ? path.substring(1) : path;
  return '$cleanBase/$cleanPath';
}

/// The parent business type returned in the "businessType" key.
class BusinessTypeInfo {
  final String? id;
  final String? name;
  final String? desc;
  final String? iconUrl;
  final String? iconPublicId;
  final String? isActive;

  const BusinessTypeInfo({
    this.id,
    this.name,
    this.desc,
    this.iconUrl,
    this.iconPublicId,
    this.isActive,
  });

  factory BusinessTypeInfo.fromJson(Map<String, dynamic> json) {
    final icon = json['icon'];
    final iconMap = icon is Map ? Map<String, dynamic>.from(icon) : null;
    return BusinessTypeInfo(
      id: _toStr(json['_id'] ?? json['id']),
      name: _toStr(json['name']),
      desc: _toStr(json['desc']),
      iconUrl: _toStr(iconMap?['url']),
      iconPublicId: _toStr(iconMap?['public_id']),
      isActive: _toStr(json['isActive']),
    );
  }

  String get displayName => name ?? '';
  String iconFullUrl(String baseUrl) => _buildUrl(baseUrl, iconUrl);
}

/// One shop type from the "data" list.
class ShopTypeModel {
  final String? id;
  final String? name;
  final String? subtitle;
  final String? icon; // plain string in this API ("" when missing)
  final String? isActive;
  final String? createdBy;
  final String? createdAt;
  final String? updatedAt;

  const ShopTypeModel({
    this.id,
    this.name,
    this.subtitle,
    this.icon,
    this.isActive,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory ShopTypeModel.fromJson(Map<String, dynamic> json) {
    return ShopTypeModel(
      id: _toStr(json['_id'] ?? json['id']),
      name: _toStr(json['name']),
      subtitle: _toStr(json['subtitle']),
      icon: _toStr(json['icon']),
      isActive: _toStr(json['isActive']),
      createdBy: _toStr(json['createdBy']),
      createdAt: _toStr(json['createdAt']),
      updatedAt: _toStr(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'name': name,
    'subtitle': subtitle,
    'icon': icon,
    'isActive': isActive,
    'createdBy': createdBy,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };

  // ---- UI helpers ----
  String get displayName => (name ?? 'Shop').toUpperCase();
  String get displaySubtitle => subtitle ?? '';
  String get key => (name ?? '').toLowerCase();
  String iconFullUrl(String baseUrl) => _buildUrl(baseUrl, icon);
}

// =============================================================================
// CONTROLLER
// =============================================================================

/// Loads the shop types of one business type:
/// GET /api/admin/vendor/shoptype/by-business/{businessTypeId}?isActive=true
class ShopTypeController extends GetxController {
  final String businessTypeId;
  ShopTypeController(this.businessTypeId);

  final DioClient _dioClient = DioClient();

  /// Your API base URL (used to build full icon URLs).
  static const String baseUrl = 'https://YOUR_API_BASE_URL';

  final RxList<ShopTypeModel> shopTypes = <ShopTypeModel>[].obs;
  final Rxn<BusinessTypeInfo> businessType = Rxn<BusinessTypeInfo>();
  final Rxn<ShopTypeModel> selectedShopType = Rxn<ShopTypeModel>();
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchShopTypes();
  }

  Future<void> fetchShopTypes() async {
    if (businessTypeId.trim().isEmpty) {
      errorMessage.value =
          'Business type is missing. Please go back and select one.';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final res = await _dioClient.get(
        "/api/admin/vendor/shoptype/by-business/$businessTypeId?isActive=true",
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        final body = res.data;

        if (body is! Map) {
          throw Exception('Unexpected response from server.');
        }
        if (body['success'] == false) {
          throw Exception(
            body['message']?.toString() ?? 'Failed to load shop types.',
          );
        }

        // Parent business type (optional)
        final bt = body['businessType'];
        businessType.value = bt is Map
            ? BusinessTypeInfo.fromJson(Map<String, dynamic>.from(bt))
            : null;

        // Shop types list
        final raw = body['data'];
        final list = raw is List
            ? raw
                  .whereType<Map>()
                  .map(
                    (e) => ShopTypeModel.fromJson(Map<String, dynamic>.from(e)),
                  )
                  .toList()
            : <ShopTypeModel>[];

        shopTypes.assignAll(list);

        // Drop selection if it no longer exists
        final sel = selectedShopType.value;
        if (sel != null && !list.any((t) => t.id == sel.id)) {
          selectedShopType.value = null;
        }
      } else {
        throw Exception(
          (res.data is Map ? res.data['message'] : null)?.toString() ??
              'Failed to load shop types.',
        );
      }
    } on DioException catch (e) {
      errorMessage.value = AppDioErrorHandler.getErrorMessage(e);
      AppToast.failed(errorMessage.value);
    } catch (e) {
      errorMessage.value = e.toString();
      AppToast.failed(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  void selectShopType(ShopTypeModel type) {
    selectedShopType.value = type;
  }

  /// Select the type and continue to the next registration step.
  void registerNow(ShopTypeModel type) {
    selectShopType(type);
    Get.toNamed(
      AppRoutes.shopkeeperProfileLocation,
      arguments: {
        'businessTypeId': businessTypeId,
        'businessTypeName': businessType.value?.name,
        'shopTypeId': type.id,
        'shopTypeName': type.name,
      },
    );
  }
}

/// Shopkeeper registration: pick a shop type loaded from
/// GET /api/admin/vendor/shoptype/by-business/{businessTypeId}?isActive=true
///
/// Usage:
///   Get.to(() => ShopkeeperRegistrationScreen(businessTypeId: id));
/// or leave the constructor empty and navigate with
///   arguments: {'businessTypeId': id}
class ShopkeeperRegistrationScreen extends StatefulWidget {
  final String? businessTypeId;

  const ShopkeeperRegistrationScreen({super.key, this.businessTypeId});

  @override
  State<ShopkeeperRegistrationScreen> createState() =>
      _ShopkeeperRegistrationScreenState();
}

class _ShopkeeperRegistrationScreenState
    extends State<ShopkeeperRegistrationScreen> {
  final ScrollController _scrollController = ScrollController();
  late final String _businessTypeId;
  late final ShopTypeController _controller;

  static const List<String> _requiredDocuments = [
    'Business / Owner PAN Card*',
    'Aadhaar Card*',
    'GST Registration (Optional)',
    'Trade License Certificate',
    'Storefront & Inventory Photos',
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

  /// Picks an icon based on the shop type name when the API has no icon.
  IconData _fallbackIconFor(ShopTypeModel type) {
    final k = type.key;
    if (k.contains('wholesale') || k.contains('distribut')) {
      return Icons.warehouse_outlined;
    }
    if (k.contains('super') || k.contains('general')) {
      return Icons.shopping_bag_outlined;
    }
    if (k.contains('grocery')) return Icons.local_grocery_store_outlined;
    return Icons.storefront_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = ShopkeeperHeaderBar.getHeight(context);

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
            // 1. SCROLLABLE CONTENT (scrolls under the green header)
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: headerHeight + 14.0),

                    AppSpacing.h16,

                    // Required Documents Card
                    _buildRequiredDocumentsCard(),

                    AppSpacing.h24,

                    // Section Title
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        'SELECT THE SHOP TYPE YOU WANT TO REGISTER FOR',
                        style: TextStyle(
                          color: Color(0xFF475569),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),

                    // Parent business type chip (e.g. "Retail")
                    Obx(() {
                      final name =
                          _controller.businessType.value?.displayName ?? '';
                      if (name.isEmpty) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD6EAE0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Business: $name',
                            style: const TextStyle(
                              color: AppColors.brandGreenDark,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      );
                    }),

                    AppSpacing.h12,

                    // Shop Type Options (loading / error / empty / list)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Obx(() {
                        final loading = _controller.isLoading.value;
                        final error = _controller.errorMessage.value;
                        final types = _controller.shopTypes;
                        final selectedId =
                            _controller.selectedShopType.value?.id;

                        if (loading && types.isEmpty)
                          return _buildLoadingState();
                        if (error.isNotEmpty && types.isEmpty) {
                          return _buildErrorState(error);
                        }
                        if (types.isEmpty) return _buildEmptyState();

                        return Column(
                          children: types.map((type) {
                            final isSelected =
                                selectedId != null && selectedId == type.id;
                            return _buildShopTypeCard(type, isSelected);
                          }).toList(),
                        );
                      }),
                    ),

                    AppSpacing.h24,
                  ],
                ),
              ),
            ),

            // 2. SHOPKEEPER ONBOARDING APP BAR
            const ShopkeeperHeaderBar(),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Required Documents Card
  // ---------------------------------------------------------------------------
  Widget _buildRequiredDocumentsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F8F9),
          borderRadius: BorderRadius.circular(18.0),
          border: Border.all(color: const Color(0xFFEEEEEE), width: 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.assignment_outlined,
                  size: 19,
                  color: AppColors.authTitleGold,
                ),
                AppSpacing.w8,
                Text(
                  'Required Documents',
                  style: TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
            AppSpacing.h12,
            ..._requiredDocuments.map(
              (doc) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE8F5E9),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.check,
                          size: 13,
                          color: AppColors.brandGreenDark,
                        ),
                      ),
                    ),
                    AppSpacing.w10,
                    Expanded(
                      child: Text(
                        doc,
                        style: TextStyle(
                          color: doc.contains('*')
                              ? const Color(0xFF334155)
                              : const Color(0xFF64748B),
                          fontSize: 13,
                          fontWeight: doc.contains('*')
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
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
  // Shop Type Card
  // ---------------------------------------------------------------------------
  Widget _buildShopTypeCard(ShopTypeModel option, bool isSelected) {
    final iconUrl = option.iconFullUrl(ShopTypeController.baseUrl);
    final subtitle = option.displaySubtitle;

    return GestureDetector(
      onTap: () => _controller.selectShopType(option),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14.0),
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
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
                  ? const Color(0x121B5E39)
                  : const Color(0x06000000),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon in circular light mint-green background
            Container(
              width: 46,
              height: 46,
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

            AppSpacing.w12,

            // Title & Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option.displayName,
                    style: const TextStyle(
                      color: AppColors.authTitleGold,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                      letterSpacing: 0.2,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    AppSpacing.h4,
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

            AppSpacing.w8,

            // "Register Now" Button (solid if selected, outlined if not)
            GestureDetector(
              onTap: () => _controller.registerNow(option),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14.0,
                  vertical: 8.0,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandGreenDark
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(22.0),
                  border: Border.all(
                    color: AppColors.brandGreenDark,
                    width: 1.4,
                  ),
                ),
                child: Text(
                  'Register Now',
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.brandGreenDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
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
          AppSpacing.h12,
          const Text(
            'Could not load shop types',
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
          AppSpacing.h12,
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
            Icons.storefront_outlined,
            size: 46,
            color: Color(0xFF94A3B8),
          ),
          AppSpacing.h12,
          const Text(
            'No shop types available',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'There are no active shop types for this business yet.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.0, color: AppColors.textSecondary),
          ),
          AppSpacing.h12,
          TextButton(
            onPressed: _controller.fetchShopTypes,
            child: const Text('Refresh'),
          ),
        ],
      ),
    );
  }
}
