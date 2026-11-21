import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/inventory/controllers/inventory_controller.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../domain/models/inventory_product.dart';

/// Add Product Screen matching MetKart Vendor design.
class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final ScrollController _scrollController = ScrollController();

  final TextEditingController _titleController = TextEditingController(
    text: 'Organic Wildflower Honey 500g',
  );
  final TextEditingController _categoryController = TextEditingController(
    text: 'dal , oil, staples , package food',
  );
  final TextEditingController _descController = TextEditingController(
    text: 'Pure raw forest wildflower honey, naturally extracted with zero added sugar or preservatives. Rich in enzymes.',
  );
  final TextEditingController _weightController = TextEditingController(
    text: '500g',
  );
  final TextEditingController _expiryController = TextEditingController(
    text: '12/31/2026',
  );
  final TextEditingController _tagController = TextEditingController(
    text: 'Organic, Raw Honey, Cold-Extracted',
  );
  final TextEditingController _priceController = TextEditingController(
    text: '450.00',
  );

  int _quantity = 10;
  final List<String> _uploadedImages = [
    AppAssets.productQuinoa,
    AppAssets.productAvocado,
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    _descController.dispose();
    _weightController.dispose();
    _expiryController.dispose();
    _tagController.dispose();
    _priceController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onUploadImage() {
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
                  'Upload Product Photo',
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
              subtitle: const Text('Take high-resolution photo'),
              onTap: () {
                Get.back();
                setState(() {
                  _uploadedImages.add(AppAssets.productCoconutOil);
                });
                Get.snackbar(
                  'Image Uploaded',
                  'Camera photo added to gallery.',
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.photo_library_outlined,
                color: AppColors.brandGreenDark,
              ),
              title: const Text('Choose from Gallery'),
              subtitle: const Text('Pick up to 3 image files'),
              onTap: () {
                Get.back();
                setState(() {
                  _uploadedImages.add(AppAssets.productMustardOil);
                });
                Get.snackbar('Image Uploaded', 'Gallery image added.');
              },
            ),
            AppSpacing.h16,
          ],
        ),
      ),
    );
  }

  void _onPublishProduct() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      Get.snackbar('Required', 'Please enter a product title.');
      return;
    }

    final price = double.tryParse(_priceController.text) ?? 240.0;
    final newProduct = ProductModel(
      id: 'MK-PRD-${DateTime.now().millisecondsSinceEpoch % 10000}',
      title: title,
      description: _descController.text.trim(),

      vendorId: "",

      category: _categoryController.text.trim(),
    );

    Get.back(result: newProduct);

    Get.snackbar(
      'Product Published',
      '$title has been added to live inventory.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.brandGreenDark,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void _onSaveDraft() {
    Get.back();
    Get.snackbar(
      'Draft Saved',
      '${_titleController.text.trim()} saved as draft.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF64748B),
      colorText: Colors.white,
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

                    // Screen Title: Add Product
                    const Text(
                      'Add Product',
                      style: TextStyle(
                        color: AppColors.authTitleGold,
                        fontSize: 18.0,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),

                    AppSpacing.h14,

                    // CARD 1: Basic Details
                    _buildBasicDetailsCard(),

                    AppSpacing.h16,

                    // CARD 2: Product Images
                    _buildProductImagesCard(),

                    AppSpacing.h16,

                    // CARD 3: Pricing & Stock
                    _buildPricingStockCard(),

                    AppSpacing.h24,

                    // BOTTOM BUTTONS: Save Draft | Publish Product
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
  // Card 1: Basic Details
  // ---------------------------------------------------------------------------
  Widget _buildBasicDetailsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Basic Details',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),

          AppSpacing.h14,

          // Product Title
          _buildFieldLabel('Product Title'),
          const SizedBox(height: 6),
          _buildTextInput(
            controller: _titleController,
            hint: 'e.g., Organic Honey 500g',
          ),

          AppSpacing.h14,

          // Category
          _buildFieldLabel('Category'),
          const SizedBox(height: 6),
          _buildTextInput(
            controller: _categoryController,
            hint: 'dal , oil, staples , package food',
          ),

          AppSpacing.h14,

          // Description
          _buildFieldLabel('Description'),
          const SizedBox(height: 6),
          _buildTextInput(
            controller: _descController,
            hint: 'Describe the item...',
            maxLines: 3,
          ),

          AppSpacing.h14,

          // Weight / Volume
          _buildFieldLabel('Weight / Volume'),
          const SizedBox(height: 6),
          _buildTextInput(
            controller: _weightController,
            hint: 'e.g., 500g, 1L, 2kg',
          ),

          AppSpacing.h14,

          // Shelf Life / Expiry
          _buildFieldLabel('Shelf Life / Expiry'),
          const SizedBox(height: 6),
          _buildTextInput(controller: _expiryController, hint: 'mm/dd/yyyy'),

          AppSpacing.h14,

          // Tags / Search Keywords
          _buildTextInput(
            controller: _tagController,
            hint: 'e.g., Organic Honey 500g',
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 2: Product Images
  // ---------------------------------------------------------------------------
  Widget _buildProductImagesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Product Images',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),

          AppSpacing.h8,

          const Text(
            'Upload at least 3 high-quality images. The first image will be the cover.',
            style: TextStyle(
              color: Color(0xFF64748B),
              fontSize: 11.5,
              height: 1.35,
            ),
          ),

          AppSpacing.h14,

          // Horizontal row of image upload slots
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // 1. Dotted Upload Box
                GestureDetector(
                  onTap: _onUploadImage,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(14.0),
                      border: Border.all(
                        color: const Color(0xFF86EFAC),
                        width: 1.4,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: AppColors.brandGreenDark,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.add_photo_alternate_outlined,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Upload',
                          style: TextStyle(
                            color: AppColors.brandGreenDark,
                            fontSize: 10.0,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // 2. Uploaded image items
                ..._uploadedImages.asMap().entries.map((entry) {
                  final index = entry.key;
                  final imgPath = entry.value;

                  return Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14.0),
                          child: Container(
                            width: 80,
                            height: 80,
                            color: const Color(0xFFF1F5F9),
                            child: Image.asset(
                              imgPath,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.image_outlined,
                                  color: Color(0xFF94A3B8),
                                );
                              },
                            ),
                          ),
                        ),
                        if (index == 0)
                          Positioned(
                            top: 4,
                            left: 4,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6.0,
                                vertical: 2.0,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.brandGreenDark,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: const Text(
                                'Cover',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Card 3: Pricing & Stock
  // ---------------------------------------------------------------------------
  Widget _buildPricingStockCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pricing & Stock',
            style: TextStyle(
              color: AppColors.authTitleGold,
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),

          AppSpacing.h14,

          // Price (₹)
          _buildFieldLabel('Price (₹)'),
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
                    color: Color(0xFF64748B),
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

          // Available Quantity
          _buildFieldLabel('Available Quantity'),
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
                    if (_quantity > 1) {
                      setState(() {
                        _quantity--;
                      });
                    }
                  },
                ),
                Text(
                  '$_quantity',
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
                  onPressed: () {
                    setState(() {
                      _quantity++;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom Action Buttons
  // ---------------------------------------------------------------------------
  Widget _buildBottomActionButtons() {
    return Row(
      children: [
        // Save Draft
        Expanded(
          flex: 1,
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _onSaveDraft,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF1F5F9),
                foregroundColor: const Color(0xFF475569),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
              child: const Text(
                'Save Draft',
                style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Publish Product
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _onPublishProduct,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandGreenDark,
                foregroundColor: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
              child: const Text(
                'Publish Product',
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
