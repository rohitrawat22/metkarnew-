import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_assets.dart';
import '../domain/models/inventory_product.dart';

/// GetX controller managing vendor product inventory, filtering, stock status, and search.
class InventoryController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;

  late final RxList<InventoryProduct> products;

  final List<String> categories = const [
    'All',
    'Edible Oils',
    'Grains & Superfoods',
    'Spices & Seasoning',
    'Flours & Staples',
    'Snacks & Superfoods',
  ];

  @override
  void onInit() {
    super.onInit();
    products = <InventoryProduct>[
      InventoryProduct(
        id: 'MK-PRD-101',
        title: 'Organic White Quinoa 500g',
        description:
            '100% certified organic quinoa grain, gluten-free, rich in protein, iron, and fiber.',
        stockText: 'Stock: 85 units',
        stockQuantity: 85,
        price: 299.0,
        imagePath: AppAssets.productQuinoa,
        category: 'Grains & Superfoods',
      ),
      InventoryProduct(
        id: 'MK-PRD-102',
        title: 'Himalayan Mineral Pink Salt 1kg',
        description:
            'Pure, unrefined edible rock salt with 84+ trace minerals for optimal cooking seasoning.',
        stockText: 'Stock: 120 units',
        stockQuantity: 120,
        price: 149.0,
        imagePath: AppAssets.productPinkSalt,
        category: 'Spices & Seasoning',
      ),
      InventoryProduct(
        id: 'MK-PRD-103',
        title: 'Extra Virgin Avocado Oil 500ml',
        description:
            'Cold-pressed pure avocado oil from Mexican avocados, high smoke point for healthy meals.',
        stockText: 'Stock: 42 units',
        stockQuantity: 42,
        price: 549.0,
        imagePath: AppAssets.productAvocado,
        category: 'Edible Oils',
      ),
      InventoryProduct(
        id: 'MK-PRD-104',
        title: 'Cold Pressed Virgin Coconut Oil 500ml',
        description:
            'Wood-pressed raw coconut oil, unbleached, zero chemical additives and rich natural aroma.',
        stockText: 'Stock: 65 units',
        stockQuantity: 65,
        price: 320.0,
        imagePath: AppAssets.productCoconutOil,
        category: 'Edible Oils',
      ),
      InventoryProduct(
        id: 'MK-PRD-105',
        title: 'Organic Roasted Seed & Quinoa Mix 400g',
        description:
            'Crunchy roasted superfood blend with quinoa, chia, flax, pumpkin, and sesame seeds.',
        stockText: 'Stock: 90 units',
        stockQuantity: 90,
        price: 380.0,
        imagePath: AppAssets.productPinkSaltAlt,
        category: 'Snacks & Superfoods',
      ),
      InventoryProduct(
        id: 'MK-PRD-106',
        title: 'Cold Pressed Pure Mustard Oil 1L',
        description:
            'Traditional kachi ghani pressed pungent mustard oil for authentic Indian culinary dishes.',
        stockText: 'Stock: 50 units',
        stockQuantity: 50,
        price: 215.0,
        imagePath: AppAssets.productMustardOil,
        category: 'Edible Oils',
      ),
      InventoryProduct(
        id: 'MK-PRD-107',
        title: 'Stoneground Whole Wheat MP Atta 5kg',
        description:
            'Slow stoneground wheat flour preserving bran & germ for soft and nutritious rotis.',
        stockText: 'Stock: 75 units',
        stockQuantity: 75,
        price: 285.0,
        imagePath: AppAssets.productWheatFlour,
        category: 'Flours & Staples',
      ),
    ].obs;

    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  List<InventoryProduct> get filteredProducts {
    return products.where((product) {
      final matchesCategory = selectedCategory.value == 'All' ||
          product.category == selectedCategory.value;
      final matchesSearch = searchQuery.value.isEmpty ||
          product.title.toLowerCase().contains(searchQuery.value) ||
          product.sku.toLowerCase().contains(searchQuery.value);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void setCategory(String category) {
    selectedCategory.value = category;
  }

  void updateProductStock(String id, int newQuantity) {
    final index = products.indexWhere((p) => p.id == id);
    if (index != -1) {
      products[index].stockQuantity = newQuantity;
      products[index].stockText = 'Stock: $newQuantity units';
      products.refresh();
    }
  }
}
