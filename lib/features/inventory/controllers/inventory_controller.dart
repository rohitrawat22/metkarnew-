import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/api/api.key.dart';
import 'package:metkart_vendor/features/api/dio.client.dart';
import 'package:metkart_vendor/features/api/dio.errro.dart';
import 'package:metkart_vendor/features/api/toast.dart';

// TODO: fix these two imports to match your project paths

class InventoryController extends GetxController {
  final DioClient _dioClient = DioClient();

  final TextEditingController searchController = TextEditingController();
  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;

  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  /// Your API base URL (used to build full image URLs).
  /// Images are under a vendor route, so they may need the auth header too.
  static const String baseUrl = "https://metkart-backend-new.onrender.com";

  /// 'All' + unique categories coming from the API (null/empty ignored).
  List<String> get categories {
    final set = <String>{};
    for (final p in products) {
      final c = (p.category ?? '').trim();
      if (c.isNotEmpty) set.add(c);
    }
    return ['All', ...set];
  }

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
    fetchProducts();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final res = await _dioClient.get("/api/vendor/products");

      if (res.statusCode == 200 || res.statusCode == 201) {
        final body = res.data;

        if (body is Map && body['success'] == false) {
          throw Exception(
            body['message']?.toString() ?? 'Failed to load products.',
          );
        }

        // Expected shape: { success: true, data: [ ... ] }
        final raw = body is Map ? body['data'] : body;

        final list = raw is List
            ? raw
                  .whereType<Map>()
                  .map(
                    (e) => ProductModel.fromJson(Map<String, dynamic>.from(e)),
                  )
                  .toList()
            : <ProductModel>[];

        products.assignAll(list);

        // Reset the selected category if it no longer exists
        if (!categories.contains(selectedCategory.value)) {
          selectedCategory.value = 'All';
        }
      } else {
        throw Exception(
          (res.data is Map ? res.data['message'] : null)?.toString() ??
              'Failed to load products.',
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

  List<ProductModel> get filteredProducts {
    return products.where((product) {
      final matchesCategory =
          selectedCategory.value == 'All' ||
          product.category == selectedCategory.value;
      final matchesSearch =
          searchQuery.value.isEmpty ||
          product.displayTitle.toLowerCase().contains(searchQuery.value) ||
          product.displayCategory.toLowerCase().contains(searchQuery.value) ||
          product.sku.toLowerCase().contains(searchQuery.value);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void setCategory(String category) {
    selectedCategory.value = category;
  }

  /// Local update only. Add an API call (e.g. PATCH /api/vendor/products/:id)
  /// here if stock should be saved on the server.
  void updateProductStock(String id, int newQuantity) {
    final index = products.indexWhere((p) => p.id == id);
    if (index != -1) {
      products[index] = products[index].copyWith(
        availableQuantity: newQuantity.toString(),
      );
    }
  }
}

/// Converts any JSON value to String? (null stays null, empty string -> null).
String? _toStr(dynamic v) {
  if (v == null) return null;
  final s = v.toString().trim();
  return s.isEmpty ? null : s;
}

class ProductImage {
  final String? filename;
  final String? mimeType;
  final String? size;
  final String? isCover; // "true" / "false"
  final String? url; // relative path from the API

  const ProductImage({
    this.filename,
    this.mimeType,
    this.size,
    this.isCover,
    this.url,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      filename: _toStr(json['filename']),
      mimeType: _toStr(json['mimeType']),
      size: _toStr(json['size']),
      isCover: _toStr(json['isCover']),
      url: _toStr(json['url']),
    );
  }

  Map<String, dynamic> toJson() => {
    'filename': filename,
    'mimeType': mimeType,
    'size': size,
    'isCover': isCover,
    'url': url,
  };

  bool get isCoverImage => (isCover ?? '').toLowerCase() == 'true';
}

class ProductModel {
  final String? id;
  final String? vendorId;
  final String? title;
  final String? category;
  final String? description;
  final String? weightVolume;
  final String? expiryDate;
  final String? price;
  final String? availableQuantity;
  final List<ProductImage>? images;
  final String? status;
  final String? createdAt;
  final String? updatedAt;

  const ProductModel({
    this.id,
    this.vendorId,
    this.title,
    this.category,
    this.description,
    this.weightVolume,
    this.expiryDate,
    this.price,
    this.availableQuantity,
    this.images,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rawImages = json['images'];
    final images = rawImages is List
        ? rawImages
              .whereType<Map>()
              .map((e) => ProductImage.fromJson(Map<String, dynamic>.from(e)))
              .toList()
        : null;

    return ProductModel(
      // API returns both "id" and "_id"
      id: _toStr(json['id'] ?? json['_id']),
      vendorId: _toStr(json['vendorId']),
      title: _toStr(json['title']),
      category: _toStr(json['category']),
      description: _toStr(json['description']),
      weightVolume: _toStr(json['weightVolume']),
      expiryDate: _toStr(json['expiryDate']),
      price: _toStr(json['price']),
      availableQuantity: _toStr(json['availableQuantity']),
      images: images,
      status: _toStr(json['status']),
      createdAt: _toStr(json['createdAt']),
      updatedAt: _toStr(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'vendorId': vendorId,
    'title': title,
    'category': category,
    'description': description,
    'weightVolume': weightVolume,
    'expiryDate': expiryDate,
    'price': price,
    'availableQuantity': availableQuantity,
    'images': images?.map((e) => e.toJson()).toList(),
    'status': status,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };

  ProductModel copyWith({
    String? title,
    String? category,
    String? description,
    String? weightVolume,
    String? price,
    String? availableQuantity,
    String? status,
  }) {
    return ProductModel(
      id: id,
      vendorId: vendorId,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      weightVolume: weightVolume ?? this.weightVolume,
      expiryDate: expiryDate,
      price: price ?? this.price,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      images: images,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  // ---------------------------------------------------------------------------
  // Non-null display helpers for the UI (fields themselves stay nullable)
  // ---------------------------------------------------------------------------

  String get displayTitle => title ?? 'Untitled';
  String get displayCategory => category ?? 'Uncategorized';
  String get displayDescription => description ?? '';
  String get displayWeight => weightVolume ?? '';
  String get displayStatus => status ?? 'draft';

  double get priceValue => double.tryParse(price ?? '') ?? 0.0;
  int get quantityValue =>
      int.tryParse(availableQuantity ?? '') ??
      (double.tryParse(availableQuantity ?? '')?.toInt() ?? 0);

  /// e.g. "₹5.99"
  String get displayPrice => '₹${priceValue.toStringAsFixed(2)}';

  String get stockText => 'Stock: $quantityValue units';

  /// Short SKU-style code derived from the id (used by search).
  String get sku {
    final v = id ?? '';
    return v.length >= 6 ? v.substring(v.length - 6).toUpperCase() : v;
  }

  bool get isDraft => displayStatus.toLowerCase() == 'draft';
  bool get isPublished => displayStatus.toLowerCase() == 'published';

  bool get hasImages => (images ?? const []).isNotEmpty;

  /// Cover image if present, otherwise the first image, otherwise null.
  ProductImage? get coverImage {
    final list = images;
    if (list == null || list.isEmpty) return null;
    return list.firstWhere((i) => i.isCoverImage, orElse: () => list.first);
  }

  /// Full URL for the cover image (empty string when no image).
  String coverImageUrl(String baseUrl) {
    final url = coverImage?.url;
    if (url == null || url.isEmpty) return '';
    return url.startsWith('http') ? url : '$baseUrl$url';
  }
}
