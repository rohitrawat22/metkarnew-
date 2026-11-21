import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/api/dio.client.dart';
import 'package:metkart_vendor/features/api/dio.errro.dart';
import 'package:metkart_vendor/features/api/toast.dart';
// TODO: fix these two imports to match your project paths
// import 'package:metkart_vendor/core/utils/app_toast.dart';
// import 'package:metkart_vendor/features/api/app_dio_error_handler.dart';

import '../../../routes/app_routes.dart';

/// GetX controller managing vendor business category selection (loaded from
/// the API) and flow progression.
class RegistrationController extends GetxController {
  final DioClient _dioClient = DioClient();

  /// Your API base URL (used to build full icon URLs).
  static const String baseUrl = 'https://metkart-backend-new.onrender.com';

  final RxList<BusinessTypeItem> businessTypes = <BusinessTypeItem>[].obs;
  final Rx<BusinessTypeItem?> selectedType = Rx<BusinessTypeItem?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt currentStep = 1.obs;

  int get totalSteps => 5;

  @override
  void onInit() {
    super.onInit();
    fetchBusinessTypes();
  }

  Future<void> fetchBusinessTypes() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final res = await _dioClient.get(
        "/api/admin/vendor/businesstype?isActive=true",
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        final body = res.data;

        if (body is Map && body['success'] == false) {
          throw Exception(
            body['message']?.toString() ?? 'Failed to load business types.',
          );
        }

        // Expected shape: { success: true, count: 1, data: [ ... ] }
        final raw = body is Map ? body['data'] : body;

        final list = raw is List
            ? raw
                  .whereType<Map>()
                  .map(
                    (e) =>
                        BusinessTypeItem.fromJson(Map<String, dynamic>.from(e)),
                  )
                  .toList()
            : <BusinessTypeItem>[];

        businessTypes.assignAll(list);

        // Drop the selection if it no longer exists in the list
        final sel = selectedType.value;
        if (sel != null && !list.any((t) => t.id == sel.id)) {
          selectedType.value = null;
        }
      } else {
        throw Exception(
          (res.data is Map ? res.data['message'] : null)?.toString() ??
              'Failed to load business types.',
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

  void selectType(BusinessTypeItem type) {
    selectedType.value = type;
  }

  /// Maps an API business type to its registration route (by name).
  String? _routeFor(BusinessTypeItem type) {
    final k = type.key;
    if (k.contains('shop')) return AppRoutes.shopkeeperRegistration;
    if (k.contains('mechanic')) return AppRoutes.mechanicRegistration;
    if (k.contains('restaurant') || k.contains('food') || k.contains('cafe')) {
      return AppRoutes.restaurantRegistration;
    }
    if (k.contains('scrap')) return AppRoutes.scrapVendorRegistration;
    return null;
  }

  void continueToNextStep() {
    final type = selectedType.value;

    if (type == null) {
      Get.snackbar(
        'Please Select Business Type',
        'Choose your business category to start your registration journey.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    final route = _routeFor(type);
    if (route == null) {
      Get.snackbar(
        'Not available yet',
        'Registration for "${type.displayName}" is not available yet.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    // Pass the selected type so the next screen can send businessTypeId
    Get.toNamed(
      route,
      arguments: {'businessTypeId': type.id, 'businessTypeName': type.name},
    );
  }
}

/// Converts any JSON value to String? (null stays null, empty string -> null).
String? _toStr(dynamic v) {
  if (v == null) return null;
  final s = v.toString().trim();
  return s.isEmpty ? null : s;
}

/// Business type coming from GET /api/vendor/businesstype?isActive=true
/// Every field is a nullable String so a missing value never crashes parsing.
class BusinessTypeItem {
  final String? id;
  final String? name;
  final String? desc;
  final String? isActive;
  final String? iconUrl; // e.g. uploads\shoptypes\xyz.png (as sent by API)
  final String? iconPublicId;
  final String? createdAt;
  final String? updatedAt;

  const BusinessTypeItem({
    this.id,
    this.name,
    this.desc,
    this.isActive,
    this.iconUrl,
    this.iconPublicId,
    this.createdAt,
    this.updatedAt,
  });

  factory BusinessTypeItem.fromJson(Map<String, dynamic> json) {
    final icon = json['icon'];
    final iconMap = icon is Map ? Map<String, dynamic>.from(icon) : null;

    return BusinessTypeItem(
      id: _toStr(json['_id'] ?? json['id']),
      name: _toStr(json['name']),
      desc: _toStr(json['desc']),
      isActive: _toStr(json['isActive']),
      iconUrl: _toStr(iconMap?['url']),
      iconPublicId: _toStr(iconMap?['public_id']),
      createdAt: _toStr(json['createdAt']),
      updatedAt: _toStr(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'name': name,
    'desc': desc,
    'isActive': isActive,
    'icon': {'url': iconUrl, 'public_id': iconPublicId},
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };

  // ---------------------------------------------------------------------------
  // Non-null helpers for the UI
  // ---------------------------------------------------------------------------

  /// Lower-case key used to match the type to a registration flow.
  String get key => (name ?? '').toLowerCase().trim();

  /// "restaurant" -> "Restaurant"
  String get displayName {
    final n = (name ?? '').trim();
    if (n.isEmpty) return 'Business';
    return n[0].toUpperCase() + n.substring(1);
  }

  String get displayDesc => desc ?? '';

  bool get active => (isActive ?? '').toLowerCase() == 'true';

  /// Builds a full icon URL. The API sends Windows-style paths
  /// ("uploads\\shoptypes\\x.png"), so backslashes are converted.
  /// Returns '' when there is no icon.
  String iconFullUrl(String baseUrl) {
    final raw = iconUrl;
    if (raw == null || raw.isEmpty) return '';
    final path = raw.replaceAll('\\', '/');
    if (path.startsWith('http')) return path;
    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return '$cleanBase/$cleanPath';
  }
}
