import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/api/dio.errro.dart';
import 'package:metkart_vendor/features/api/toast.dart' show AppToast;

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

import '../widgets/shopkeeper_header_bar.dart';
import '../../common/widgets/registration_progress_bar.dart';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/api/dio.client.dart';

// TODO: fix these two imports to match your project paths
// import 'package:metkart_vendor/core/utils/app_toast.dart';
// import 'package:metkart_vendor/features/api/app_dio_error_handler.dart';
import '../../../../routes/app_routes.dart';

// =============================================================================
// MODELS (every field is a nullable String so nothing can crash parsing)
// =============================================================================

String? _toStr(dynamic v) {
  if (v == null) return null;
  final s = v.toString().trim();
  return s.isEmpty ? null : s;
}

bool _toBool(String? v) => (v ?? '').toLowerCase() == 'true';

/// One product category from
/// GET /api/admin/vendor/productcategory/by-shoptype/{shopTypeId}?isActive=true
class ProductCategoryModel {
  final String? id;
  final String? shopTypeId;
  final String? productCategoryName;
  final String? isActive;
  final String? createdBy;
  final String? createdAt;
  final String? updatedAt;

  const ProductCategoryModel({
    this.id,
    this.shopTypeId,
    this.productCategoryName,
    this.isActive,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoryModel(
      id: _toStr(json['_id'] ?? json['id']),
      shopTypeId: _toStr(json['shopTypeId']),
      productCategoryName: _toStr(json['productCategoryName']),
      isActive: _toStr(json['isActive']),
      createdBy: _toStr(json['createdBy']),
      createdAt: _toStr(json['createdAt']),
      updatedAt: _toStr(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'shopTypeId': shopTypeId,
    'productCategoryName': productCategoryName,
    'isActive': isActive,
    'createdBy': createdBy,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };

  String get displayName => productCategoryName ?? 'Unnamed category';
}

/// All the values entered on the "Profile & Location" screen (Step 2).
/// Every field is a nullable String; flags are stored as "true"/"false".
class ShopProfileLocationModel {
  // Shop details
  final String? shopTypeId;
  final String? productCategoryId;
  final String? productCategoryName;
  final String? shopName;

  // Owner details
  final String? ownerName;
  final String? email;
  final String? mobile;
  final String? canOperateApp;
  final String? sameAsOwnerMobile;

  // Address / location
  final String? shopNo;
  final String? floor;
  final String? area;
  final String? city;
  final String? landmark;

  const ShopProfileLocationModel({
    this.shopTypeId,
    this.productCategoryId,
    this.productCategoryName,
    this.shopName,
    this.ownerName,
    this.email,
    this.mobile,
    this.canOperateApp,
    this.sameAsOwnerMobile,
    this.shopNo,
    this.floor,
    this.area,
    this.city,
    this.landmark,
  });

  factory ShopProfileLocationModel.fromJson(Map<String, dynamic> json) {
    final address = json['address'] is Map
        ? Map<String, dynamic>.from(json['address'])
        : <String, dynamic>{};
    return ShopProfileLocationModel(
      shopTypeId: _toStr(json['shopTypeId']),
      productCategoryId: _toStr(json['productCategoryId']),
      productCategoryName: _toStr(json['productCategoryName']),
      shopName: _toStr(json['shopName']),
      ownerName: _toStr(json['ownerName']),
      email: _toStr(json['email']),
      mobile: _toStr(json['mobile']),
      canOperateApp: _toStr(json['canOperateApp']),
      sameAsOwnerMobile: _toStr(json['sameAsOwnerMobile']),
      shopNo: _toStr(address['shopNo']),
      floor: _toStr(address['floor']),
      area: _toStr(address['area']),
      city: _toStr(address['city']),
      landmark: _toStr(address['landmark']),
    );
  }

  /// NOTE: key names are assumed. Rename them to match your backend.
  Map<String, dynamic> toJson() => {
    'shopTypeId': shopTypeId,
    'productCategoryId': productCategoryId,
    'shopName': shopName,
    'ownerName': ownerName,
    'email': email,
    'mobile': mobile,
    'canOperateApp': _toBool(canOperateApp),
    'sameAsOwnerMobile': _toBool(sameAsOwnerMobile),
    'address': {
      'shopNo': shopNo,
      'floor': floor,
      'area': area,
      'city': city,
      'landmark': landmark,
    },
  };

  bool get canOperateAppValue => _toBool(canOperateApp);
  bool get sameAsOwnerMobileValue => _toBool(sameAsOwnerMobile);
}

// =============================================================================
// CONTROLLER
// =============================================================================

class ShopProfileLocationController extends GetxController {
  final String shopTypeId;
  ShopProfileLocationController(this.shopTypeId);

  final DioClient _dioClient = DioClient();

  // ---- Product categories (from API) ----
  final RxList<ProductCategoryModel> categories = <ProductCategoryModel>[].obs;
  final Rxn<ProductCategoryModel> selectedCategory =
      Rxn<ProductCategoryModel>();
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  // ---- Form fields ----
  final TextEditingController shopNameController = TextEditingController();
  final TextEditingController ownerNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController shopNoController = TextEditingController();
  final TextEditingController floorController = TextEditingController();
  final TextEditingController areaController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();

  final RxBool canOperateApp = true.obs;
  final RxBool sameAsOwnerMobile = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  @override
  void onClose() {
    shopNameController.dispose();
    ownerNameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    shopNoController.dispose();
    floorController.dispose();
    areaController.dispose();
    cityController.dispose();
    landmarkController.dispose();
    super.onClose();
  }

  // ---------------------------------------------------------------------------
  // API
  // ---------------------------------------------------------------------------
  Future<void> fetchCategories() async {
    if (shopTypeId.trim().isEmpty) {
      errorMessage.value =
          'Shop type is missing. Please go back and select one.';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final res = await _dioClient.get(
        "/api/admin/vendor/productcategory/by-shoptype/$shopTypeId?isActive=true",
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        final body = res.data;

        if (body is! Map) throw Exception('Unexpected response from server.');
        if (body['success'] == false) {
          throw Exception(
            body['message']?.toString() ?? 'Failed to load categories.',
          );
        }

        final raw = body['data'];
        final list = raw is List
            ? raw
                  .whereType<Map>()
                  .map(
                    (e) => ProductCategoryModel.fromJson(
                      Map<String, dynamic>.from(e),
                    ),
                  )
                  .toList()
            : <ProductCategoryModel>[];

        categories.assignAll(list);

        // Drop selection if it no longer exists
        final sel = selectedCategory.value;
        if (sel != null && !list.any((c) => c.id == sel.id)) {
          selectedCategory.value = null;
        }
      } else {
        throw Exception(
          (res.data is Map ? res.data['message'] : null)?.toString() ??
              'Failed to load categories.',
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

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------
  void selectCategoryById(String? id) {
    if (id == null) {
      selectedCategory.value = null;
      return;
    }
    final index = categories.indexWhere((c) => c.id == id);
    selectedCategory.value = index == -1 ? null : categories[index];
  }

  void toggleCanOperateApp() => canOperateApp.value = !canOperateApp.value;

  void toggleSameAsOwnerMobile() =>
      sameAsOwnerMobile.value = !sameAsOwnerMobile.value;

  String _t(TextEditingController c) => c.text.trim();

  void _error(String message) {
    Get.snackbar(
      'Required',
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  bool validate() {
    if (selectedCategory.value == null) {
      _error('Please select a product category.');
      return false;
    }
    if (_t(shopNameController).isEmpty) {
      _error('Please enter your business / shop name.');
      return false;
    }
    if (_t(ownerNameController).isEmpty) {
      _error("Please enter the owner's full name.");
      return false;
    }
    final email = _t(emailController);
    if (!GetUtils.isEmail(email)) {
      _error('Please enter a valid email address.');
      return false;
    }
    if (!RegExp(r'^[0-9]{10}$').hasMatch(_t(mobileController))) {
      _error('Please enter a valid 10-digit mobile number.');
      return false;
    }
    if (_t(shopNoController).isEmpty) {
      _error('Please enter shop no. / building no.');
      return false;
    }
    if (_t(areaController).isEmpty) {
      _error('Please enter area / sector / locality.');
      return false;
    }
    if (_t(cityController).isEmpty) {
      _error('Please enter your city.');
      return false;
    }
    return true;
  }

  /// Builds the model from the current form values.
  ShopProfileLocationModel buildProfile() {
    String? orNull(String v) => v.isEmpty ? null : v;
    return ShopProfileLocationModel(
      shopTypeId: shopTypeId,
      productCategoryId: selectedCategory.value?.id,
      productCategoryName: selectedCategory.value?.productCategoryName,
      shopName: orNull(_t(shopNameController)),
      ownerName: orNull(_t(ownerNameController)),
      email: orNull(_t(emailController)),
      mobile: orNull(_t(mobileController)),
      canOperateApp: canOperateApp.value.toString(),
      sameAsOwnerMobile: sameAsOwnerMobile.value.toString(),
      shopNo: orNull(_t(shopNoController)),
      floor: orNull(_t(floorController)),
      area: orNull(_t(areaController)),
      city: orNull(_t(cityController)),
      landmark: orNull(_t(landmarkController)),
    );
  }

  /// Validate, then continue to the next step with everything collected so far.
  void proceed() {
    // if (!validate()) return;

    final previous = Get.arguments is Map
        ? Map<String, dynamic>.from(Get.arguments as Map)
        : <String, dynamic>{};

    Get.toNamed(
      AppRoutes.shopkeeperDeliveryMenu,
      arguments: {
        ...previous, // businessTypeId, shopTypeName, ...
        'shopTypeId': shopTypeId,
        'profile': buildProfile(),
      },
    );
  }
}

/// Step 2 of 5: Shop details, owner details and pickup location.
/// Product categories are loaded from
/// GET /api/admin/vendor/productcategory/by-shoptype/{shopTypeId}?isActive=true
///
/// Usage:
///   Get.to(() => ShopkeeperProfileLocationScreen(shopTypeId: id));
/// or navigate with arguments: {'shopTypeId': id}
class ShopkeeperProfileLocationScreen extends StatefulWidget {
  final String? shopTypeId;

  const ShopkeeperProfileLocationScreen({super.key, this.shopTypeId});

  @override
  State<ShopkeeperProfileLocationScreen> createState() =>
      _ShopkeeperProfileLocationScreenState();
}

class _ShopkeeperProfileLocationScreenState
    extends State<ShopkeeperProfileLocationScreen> {
  final ScrollController _scrollController = ScrollController();
  late final String _shopTypeId;
  late final ShopProfileLocationController _c;

  @override
  void initState() {
    super.initState();

    // 1. constructor value, 2. Get.arguments fallback, 3. empty
    final args = Get.arguments;
    _shopTypeId =
        widget.shopTypeId ??
        (args is Map ? args['shopTypeId']?.toString() : null) ??
        '';

    _c = Get.put(ShopProfileLocationController(_shopTypeId), tag: _shopTypeId);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    if (Get.isRegistered<ShopProfileLocationController>(tag: _shopTypeId)) {
      Get.delete<ShopProfileLocationController>(tag: _shopTypeId);
    }
    super.dispose();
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
        backgroundColor: const Color(0xFFF8F9FA),
        body: Stack(
          children: [
            // FOREGROUND LAYER: Scrollable Content
            SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: headerHeight + 14.0),

                  // Step Progress Line (Step 2 of 5)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: RegistrationProgressBar(
                      currentStep: 2,
                      totalSteps: 5,
                      height: 4.5,
                    ),
                  ),

                  AppSpacing.h14,

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Fill in basic details and location for your vendor account setup.',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),

                  AppSpacing.h16,

                  // Card 1: Shop Details
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildShopDetailsCard(),
                  ),

                  AppSpacing.h16,

                  // Card 2: Owner Details
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildOwnerDetailsCard(),
                  ),

                  AppSpacing.h16,

                  // Card 3: Location / Map
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildLocationCard(),
                  ),

                  AppSpacing.h24,

                  // Action Button: Proceed To Next Step
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _c.proceed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brandGreenDark,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'PROCEED TO NEXT STEP',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                            AppSpacing.w8,
                            Icon(Icons.arrow_forward_rounded, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.h32,
                ],
              ),
            ),

            // SHOPKEEPER ONBOARDING APP BAR
            const ShopkeeperHeaderBar(currentStep: 2, totalSteps: 5),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 1: Shop Details
  // ---------------------------------------------------------------------------
  Widget _buildShopDetailsCard() {
    return _buildCardContainer(
      titleIcon: Icons.storefront_outlined,
      titleText: 'Shop Details',
      children: [
        _buildFieldLabel('Product Category / Selection *'),
        AppSpacing.h6,
        _buildCategoryDropdown(),
        AppSpacing.h14,
        _buildFieldLabel('Business / Shop Name (as per trade / PAN) *'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.shopNameController,
          hint: 'Enter shop name',
        ),
      ],
    );
  }

  /// Category dropdown filled from the API (loading / error / empty / data).
  Widget _buildCategoryDropdown() {
    return Obx(() {
      final loading = _c.isLoading.value;
      final error = _c.errorMessage.value;
      final cats = _c.categories.where((e) => e.id != null).toList();

      if (loading && cats.isEmpty) {
        return _buildDropdownShell(
          child: const Row(
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.brandGreenDark,
                ),
              ),
              SizedBox(width: 10),
              Text(
                'Loading categories...',
                style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
              ),
            ],
          ),
        );
      }

      if (error.isNotEmpty && cats.isEmpty) {
        return _buildDropdownShell(
          child: Row(
            children: [
              const Icon(
                Icons.error_outline_rounded,
                size: 18,
                color: Color(0xFFDC2626),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  error,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFDC2626),
                    fontSize: 12,
                  ),
                ),
              ),
              TextButton(
                onPressed: _c.fetchCategories,
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      if (cats.isEmpty) {
        return _buildDropdownShell(
          child: const Text(
            'No categories available for this shop type',
            style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
          ),
        );
      }

      final selectedId = _c.selectedCategory.value?.id;
      final validValue = cats.any((e) => e.id == selectedId)
          ? selectedId
          : null;

      return _buildDropdownShell(
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: validValue,
            hint: const Text(
              'Select a category',
              style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
            ),
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Color(0xFF64748B),
            ),
            items: cats.map((cat) {
              return DropdownMenuItem<String>(
                value: cat.id,
                child: Text(
                  cat.displayName,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
            onChanged: _c.selectCategoryById,
          ),
        ),
      );
    });
  }

  Widget _buildDropdownShell({required Widget child}) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: child,
    );
  }

  // ---------------------------------------------------------------------------
  // Card 2: Owner Details
  // ---------------------------------------------------------------------------
  Widget _buildOwnerDetailsCard() {
    return _buildCardContainer(
      titleIcon: Icons.person_outline_rounded,
      titleText: 'Owner Details',
      trailingText: '(As per PAN or ID)',
      children: [
        _buildFieldLabel('Full Name *'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.ownerNameController,
          hint: "Enter owner's full name",
          textCapitalization: TextCapitalization.words,
        ),
        AppSpacing.h14,
        _buildFieldLabel('Email Address *'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.emailController,
          hint: 'username@example.com',
          keyboardType: TextInputType.emailAddress,
        ),
        AppSpacing.h14,
        _buildFieldLabel('Mobile Number *'),
        AppSpacing.h6,
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 14.0,
                ),
                decoration: const BoxDecoration(
                  border: Border(right: BorderSide(color: Color(0xFFE2E8F0))),
                ),
                child: const Text(
                  '+91',
                  style: TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: TextField(
                  controller: _c.mobileController,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: const InputDecoration(
                    hintText: '10-digit mobile number',
                    hintStyle: TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 13.5,
                    ),
                    counterText: '',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.0,
                      vertical: 14.0,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
        AppSpacing.h10,
        const Row(
          children: [
            Icon(
              Icons.chat_bubble_outline_rounded,
              size: 15,
              color: Color(0xFF165330),
            ),
            AppSpacing.w6,
            Text(
              'Verify with WhatsApp OTP',
              style: TextStyle(
                color: Color(0xFF165330),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        AppSpacing.h14,

        // Checkbox: Can shopkeeper operate app
        Obx(
          () => _buildToggleRow(
            selected: _c.canOperateApp.value,
            isCheckbox: true,
            label: 'Can shopkeeper operate the MetKart App?',
            onTap: _c.toggleCanOperateApp,
          ),
        ),
        AppSpacing.h14,

        // Radio: Same as owner mobile number
        Obx(
          () => _buildToggleRow(
            selected: _c.sameAsOwnerMobile.value,
            isCheckbox: false,
            label: 'Shopkeeper Primary Contact: Same as owner mobile number',
            onTap: _c.toggleSameAsOwnerMobile,
          ),
        ),
      ],
    );
  }

  Widget _buildToggleRow({
    required bool selected,
    required bool isCheckbox,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: isCheckbox ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: isCheckbox ? BorderRadius.circular(5) : null,
              color: selected ? AppColors.brandGreenDark : Colors.transparent,
              border: Border.all(
                color: selected
                    ? AppColors.brandGreenDark
                    : const Color(0xFF94A3B8),
                width: 1.5,
              ),
            ),
            child: selected
                ? Center(
                    child: Icon(
                      isCheckbox ? Icons.check : Icons.circle,
                      size: isCheckbox ? 14 : 8,
                      color: Colors.white,
                    ),
                  )
                : null,
          ),
          AppSpacing.w10,
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF334155),
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 3: Location / Map
  // ---------------------------------------------------------------------------
  Widget _buildLocationCard() {
    return _buildCardContainer(
      titleIcon: Icons.location_on_outlined,
      titleText: "ADD YOUR SHOP KEEPER'S LOCATION FOR ORDER PICKUP",
      children: [
        // Styled Map Preview Widget
        Container(
          height: 155,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(14.0),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14.0),
                  child: CustomPaint(painter: _MapPreviewPainter()),
                ),
              ),
              // Floating Search Box
              Positioned(
                top: 10,
                left: 12,
                right: 12,
                child: Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1A000000),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, size: 18, color: Color(0xFF64748B)),
                      AppSpacing.w8,
                      Expanded(
                        child: Text(
                          'Search area or street...',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Center Map Pin Marker
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 3.0,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.brandGreenDark,
                        borderRadius: BorderRadius.circular(8.0),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x2A000000),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Text(
                        'MetKart Pickup',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.location_pin,
                      size: 34,
                      color: Color(0xFFE53935),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        AppSpacing.h16,

        _buildFieldLabel('Shop No. / Building No. *'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.shopNoController,
          hint: 'e.g. Shop 12, Ground Floor',
        ),

        AppSpacing.h14,

        _buildFieldLabel('Floor / Wing'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.floorController,
          hint: 'e.g. Connaught Plaza',
        ),

        AppSpacing.h14,

        _buildFieldLabel('Area / Sector / Locality *'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.areaController,
          hint: 'Start typing area...',
        ),

        AppSpacing.h14,

        _buildFieldLabel('City *'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.cityController,
          hint: 'Enter City',
          textCapitalization: TextCapitalization.words,
        ),

        AppSpacing.h14,

        _buildFieldLabel('Add Any Nearby Landmark'),
        AppSpacing.h6,
        _buildTextInput(
          controller: _c.landmarkController,
          hint: 'e.g. Near Metro Station',
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Shared helpers
  // ---------------------------------------------------------------------------
  Widget _buildCardContainer({
    required IconData titleIcon,
    required String titleText,
    String? trailingText,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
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
              Icon(titleIcon, size: 19, color: AppColors.authTitleGold),
              AppSpacing.w8,
              Expanded(
                child: Text(
                  titleText,
                  style: const TextStyle(
                    color: AppColors.authTitleGold,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              if (trailingText != null)
                Text(
                  trailingText,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11,
                  ),
                ),
            ],
          ),
          AppSpacing.h14,
          ...children,
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF334155),
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildTextInput({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14.0,
            vertical: 13.0,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

/// Lightweight CustomPainter that renders subtle street map grid lines
class _MapPreviewPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPaint = Paint()..color = const Color(0xFFEAEFF5);
    canvas.drawRect(Offset.zero & size, backgroundPaint);

    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 6.0
      ..style = PaintingStyle.stroke;

    final path = Path();
    // Horizontal main road
    path.moveTo(0, size.height * 0.45);
    path.lineTo(size.width, size.height * 0.45);

    // Diagonal arterial road
    path.moveTo(size.width * 0.2, 0);
    path.lineTo(size.width * 0.8, size.height);

    // Secondary road
    path.moveTo(size.width * 0.65, 0);
    path.lineTo(size.width * 0.4, size.height);

    canvas.drawPath(path, roadPaint);

    final blockPaint = Paint()
      ..color = const Color(0xFFDCE4EE)
      ..style = PaintingStyle.fill;

    // Small city blocks
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.05, size.height * 0.1, 40, 30),
        const Radius.circular(4),
      ),
      blockPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.75, size.height * 0.6, 50, 35),
        const Radius.circular(4),
      ),
      blockPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
