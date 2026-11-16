import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../common/models/business_type.dart';
import '../../../routes/app_routes.dart';

/// GetX controller managing vendor business category selection and flow progression.
class RegistrationController extends GetxController {
  final Rx<BusinessType?> selectedType = Rx<BusinessType?>(null);
  final RxInt currentStep = 1.obs;

  int get totalSteps => 5;

  void selectType(BusinessType type) {
    selectedType.value = type;
  }

  void continueToNextStep() {
    if (selectedType.value == null) {
      Get.snackbar(
        'Please Select Business Type',
        'Choose your business category to start your registration journey.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (selectedType.value == BusinessType.shopkeeper) {
      Get.toNamed(AppRoutes.shopkeeperRegistration);
    } else if (selectedType.value == BusinessType.mechanic) {
      Get.toNamed(AppRoutes.mechanicRegistration);
    } else if (selectedType.value == BusinessType.restaurant) {
      Get.toNamed(AppRoutes.restaurantRegistration);
    } else if (selectedType.value == BusinessType.scrapVendor) {
      Get.toNamed(AppRoutes.scrapVendorRegistration);
    }
  }
}
