import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/api/dio.client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../controllers/inventory_controller.dart';

/// Screen for editing an existing product (ProductModel from the API).
/// Pass the product via: Get.toNamed(AppRoutes.editProduct, arguments: product)
/// Returns the updated ProductModel on success.
class EditProductScreen extends StatefulWidget {
  const EditProductScreen({super.key});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final DioClient _dioClient = DioClient();
  final ScrollController _scrollController = ScrollController();

  late TextEditingController _nameController;
  late TextEditingController _weightController;
  late TextEditingController _descController;
  late TextEditingController _priceController;

  ProductModel? _product;
  late int _stockQuantity;
  late String _selectedCategory;
  late List<String> _categories;

  bool _isSaving = false;

  bool _hasActiveOffer = true;
  String _offerTitle = 'Eco-Warrior Discount';
  String _offerSubtitle = '15% off for verified returnable packaging';

  final List<String> _defaultCategories = [
    'Fresh Produce',
    'Staples',
    'Grains & Superfoods',
    'Edible Oils',
    'Spices & Seasoning',
    'Flour & Bakery',
    'Household & Eco Living',
  ];

  /// Auth headers for image requests (vendor image routes are protected).
  /// TODO: return your real token, e.g. {'Authorization': 'Bearer $token'}
  Map<String, String> get _imageHeaders => const {};

  @override
  void initState() {
    super.initState();

    // Product passed as navigation argument (may be null / wrong type)
    final args = Get.arguments;
    _product = args is ProductModel ? args : null;
    final p = _product;

    _nameController = TextEditingController(text: p?.title ?? '');
    _weightController = TextEditingController(text: p?.weightVolume ?? '');
    _descController = TextEditingController(text: p?.description ?? '');
    _priceController = TextEditingController(text: p?.price ?? '');

    _stockQuantity = p?.quantityValue ?? 0;

    // Make sure the product's own category exists in the dropdown
    _categories = [..._defaultCategories];
    final cat = (p?.category ?? '').trim();
    if (cat.isNotEmpty && !_categories.contains(cat)) {
      _categories.insert(0, cat);
    }
    _selectedCategory = cat.isNotEmpty ? cat : _categories.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _weightController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onReplaceImage() {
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
                  'Choose Product Photo',
                  style: TextStyle(
                    fontSize: 17,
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
              leading: const Icon(
                Icons.camera_alt_outlined,
                color: AppColors.brandGreenDark,
              ),
              title: const Text('Capture with Camera'),
              subtitle: const Text('Take a clear product pack photo'),
              onTap: () {
                Get.back();
                // TODO: integrate image_picker + upload endpoint
                Get.snackbar('Camera', 'Image upload is not connected yet.');
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.photo_library_outlined,
                color: AppColors.brandGreenDark,
              ),
              title: const Text('Select from Gallery'),
              subtitle: const Text('Choose JPG/PNG file from storage'),
              onTap: () {
                Get.back();
                // TODO: integrate image_picker + upload endpoint
                Get.snackbar('Gallery', 'Image upload is not connected yet.');
              },
            ),
            AppSpacing.h16,
          ],
        ),
      ),
    );
  }

  void _onAddOffer() {
    final titleCtrl = TextEditingController(text: 'Seasonal Green Deal');
    final descCtrl = TextEditingController(
      text: '10% instant rebate on eco orders',
    );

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
                  'Add Promotional Offer',
                  style: TextStyle(
                    fontSize: 17,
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
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(
                labelText: 'Offer Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
            ),
            AppSpacing.h12,
            TextField(
              controller: descCtrl,
              decoration: InputDecoration(
                labelText: 'Discount Terms',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
            ),
            AppSpacing.h16,
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _hasActiveOffer = true;
                    _offerTitle = titleCtrl.text.trim();
                    _offerSubtitle = descCtrl.text.trim();
                  });
                  Get.back();
                  Get.snackbar(
                    'Offer Added',
                    'Promotional deal activated for this item.',
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.brandGreenDark,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                ),
                child: const Text(
                  'Activate Offer',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
            AppSpacing.h16,
          ],
        ),
      ),
    );
  }

  Future<void> _onSaveChanges() async {
    final p = _product;
    if (p == null || (p.id ?? '').isEmpty) {
      Get.snackbar('Error', 'No product selected to edit.');
      return;
    }

    final name = _nameController.text.trim();
    if (name.isEmpty) {
      Get.snackbar('Required', 'Product name cannot be empty.');
      return;
    }

    final price = double.tryParse(_priceController.text.trim());
    if (price == null || price < 0) {
      Get.snackbar('Invalid price', 'Please enter a valid price.');
      return;
    }

    try {
      setState(() => _isSaving = true);

      final body = {
        'title': name,
        'category': _selectedCategory,
        'description': _descController.text.trim(),
        'weightVolume': _weightController.text.trim(),
        'price': price,
        'availableQuantity': _stockQuantity,
      };

      // NOTE: assumed endpoint/method. Change to match your backend
      // (PUT or PATCH). If DioClient has no put(), add it there.
      final res = await _dioClient.put(
        '/api/vendor/products/${p.id}',
        data: body,
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        final updated = p.copyWith(
          title: name,
          category: _selectedCategory,
          description: _descController.text.trim(),
          weightVolume: _weightController.text.trim(),
          price: price.toString(),
          availableQuantity: _stockQuantity.toString(),
        );

        Get.back(result: updated);

        Get.snackbar(
          'Product Updated',
          '${updated.displayTitle} has been updated in your inventory.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.brandGreenDark,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.all(16),
          borderRadius: 12,
        );
      } else {
        final msg = res.data is Map ? res.data['message']?.toString() : null;
        throw Exception(msg ?? 'Failed to update product.');
      }
    } on DioException catch (e) {
      final data = e.response?.data;
      final msg = data is Map ? data['message']?.toString() : null;
      Get.snackbar('Update failed', msg ?? e.message ?? 'Network error.');
    } catch (e) {
      Get.snackbar('Update failed', e.toString());
    } finally {
      if (mounted) setState(() => _isSaving = false);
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
        backgroundColor: const Color(0xFFF9F9FB),
        body: Column(
          children: [
            // 1. TOP BRAND GREEN HEADER BAR
            _buildTopHeader(),

            // 2. SCROLLABLE FORM CONTENT
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSpacing.h16,

                    const Text(
                      'Edit Products',
                      style: TextStyle(
                        color: AppColors.authTitleGold,
                        fontSize: 18.0,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),

                    AppSpacing.h14,

                    // 1. PRODUCT IMAGE WITH REPLACE IMAGE PILL
                    _buildProductImageSection(),

                    AppSpacing.h16,

                    // 2. CARD: ITEM DETAILS
                    _buildItemDetailsCard(),

                    AppSpacing.h16,

                    // 3. CARD: PRICING & INVENTORY
                    _buildPricingInventoryCard(),

                    AppSpacing.h16,

                    // 4. CARD: ACTIVE OFFERS
                    _buildActiveOffersCard(),

                    AppSpacing.h24,

                    // 5. BOTTOM ACTION BUTTONS: Cancel | Save Changes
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
  // Product Image Section with "Replace Image" floating button
  // ---------------------------------------------------------------------------
  Widget _buildImagePlaceholder() {
    return Container(
      color: const Color(0xFFE2E8F0),
      child: const Center(
        child: Icon(Icons.image_outlined, size: 48, color: Color(0xFF94A3B8)),
      ),
    );
  }

  Widget _buildProductImageSection() {
    final imageUrl = _product?.coverImageUrl(InventoryController.baseUrl) ?? '';

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18.0),
              child: Container(
                height: 165.0,
                width: double.infinity,
                color: const Color(0xFFF1F5F9),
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
                              width: 24,
                              height: 24,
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
            ),

            // Translucent Floating Pill Button: Replace Image
            GestureDetector(
              onTap: _onReplaceImage,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14.0,
                  vertical: 7.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFAFDF8EE),
                  borderRadius: BorderRadius.circular(20.0),
                  border: Border.all(
                    color: const Color(0xFFE5D5A6),
                    width: 1.0,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.image_outlined,
                      size: 15,
                      color: Color(0xFF8C6B2D),
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Replace Image',
                      style: TextStyle(
                        color: Color(0xFF8C6B2D),
                        fontSize: 12.0,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        AppSpacing.h8,

        const Text(
          'Recommended size: 1200 x 800px (JPG, PNG)',
          style: TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 11.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Card 1: Item Details
  // ---------------------------------------------------------------------------
  Widget _buildItemDetailsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Item Details',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),

          AppSpacing.h14,

          // Product Name
          _buildFieldLabel('Product Name'),
          const SizedBox(height: 6),
          _buildTextInput(
            controller: _nameController,
            hint: 'Enter product name',
          ),

          AppSpacing.h14,

          // Category Dropdown
          _buildFieldLabel('Category'),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 1.0),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedCategory,
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFF64748B),
                ),
                style: const TextStyle(
                  color: Color(0xFF1E293B),
                  fontSize: 13.0,
                  fontWeight: FontWeight.w600,
                ),
                items: _categories.map((cat) {
                  return DropdownMenuItem<String>(value: cat, child: Text(cat));
                }).toList(),
                onChanged: (newCat) {
                  if (newCat != null) {
                    setState(() => _selectedCategory = newCat);
                  }
                },
              ),
            ),
          ),

          AppSpacing.h14,

          // Weight / Volume
          _buildFieldLabel('Weight / Volume'),
          const SizedBox(height: 6),
          _buildTextInput(
            controller: _weightController,
            hint: 'e.g., 1 kg, 500 ml',
          ),

          AppSpacing.h14,

          // Description
          _buildFieldLabel('Description'),
          const SizedBox(height: 6),
          _buildTextInput(
            controller: _descController,
            hint: 'Enter product details...',
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 2: Pricing & Inventory
  // ---------------------------------------------------------------------------
  Widget _buildPricingInventoryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pricing & Inventory',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),

          AppSpacing.h14,

          // Base Price
          _buildFieldLabel('Base Price'),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 1.0),
            ),
            child: Row(
              children: [
                const Text(
                  '₹ ',
                  style: TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 14.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Expanded(
                  child: TextField(
                    controller: _priceController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                    ],
                    style: const TextStyle(
                      color: Color(0xFF1E293B),
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: '0.00',
                    ),
                  ),
                ),
              ],
            ),
          ),

          AppSpacing.h14,

          // Stock Quantity with Stepper
          _buildFieldLabel('Stock Quantity'),
          const SizedBox(height: 6),
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 1.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.remove,
                    size: 18,
                    color: Color(0xFF64748B),
                  ),
                  onPressed: () {
                    if (_stockQuantity > 0) {
                      setState(() => _stockQuantity--);
                    }
                  },
                ),
                Text(
                  '$_stockQuantity',
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 14.0,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.add,
                    size: 18,
                    color: Color(0xFF64748B),
                  ),
                  onPressed: () => setState(() => _stockQuantity++),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 3: Active Offers
  // ---------------------------------------------------------------------------
  Widget _buildActiveOffersCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Active Offers',
                style: TextStyle(
                  color: AppColors.brandGreenDark,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              GestureDetector(
                onTap: _onAddOffer,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD6EAE0),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: const Text(
                    '+ Add Deal',
                    style: TextStyle(
                      color: AppColors.brandGreenDark,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),

          AppSpacing.h12,

          if (_hasActiveOffer)
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14.0),
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1.0),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF59E0B),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.eco_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _offerTitle,
                          style: const TextStyle(
                            color: Color(0xFF1E293B),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _offerSubtitle,
                          style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.mode_edit_outline_rounded,
                      size: 16,
                      color: Color(0xFF64748B),
                    ),
                    onPressed: _onAddOffer,
                    visualDensity: VisualDensity.compact,
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 16,
                      color: Color(0xFFDC2626),
                    ),
                    onPressed: () {
                      setState(() => _hasActiveOffer = false);
                      Get.snackbar(
                        'Offer Removed',
                        'Deal removed from this product.',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            )
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14.0),
              child: const Center(
                child: Text(
                  'No promotional deals linked yet. Tap "+ Add Deal" above.',
                  style: TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom Buttons: Cancel | Save Changes
  // ---------------------------------------------------------------------------
  Widget _buildBottomActionButtons() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _isSaving ? null : () => Get.back(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF1F5F9),
                foregroundColor: const Color(0xFF475569),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _onSaveChanges,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandGreenDark,
                foregroundColor: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
              child: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text(
                      'Save Changes',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------
  BoxDecoration _cardDecoration() {
    return BoxDecoration(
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
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF8C7B5C),
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildTextInput({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.0),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 13.0,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 13.0,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14.0,
            vertical: 12.0,
          ),
        ),
      ),
    );
  }
}
