import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';

enum ShopType {
  wholesaler,
  retailer,
  supermarket,
}

/// GetX controller managing state and step progression for Shopkeeper onboarding flow.
class ShopkeeperController extends GetxController {
  final RxInt currentStep = 1.obs;
  final RxBool isGstRegistered = true.obs;
  final RxBool agreedToTerms = true.obs;
  final Rx<ShopType> selectedShopType = ShopType.wholesaler.obs;

  String get roleRegistrationSubtitle {
    switch (selectedShopType.value) {
      case ShopType.wholesaler:
        return 'WHOLESALER Registration';
      case ShopType.retailer:
        return 'RETAILER Registration';
      case ShopType.supermarket:
        return 'SUPERMARKET Registration';
    }
  }

  void selectShopType(ShopType type) {
    selectedShopType.value = type;
  }

  void toggleGst(bool val) {
    isGstRegistered.value = val;
  }

  void toggleTerms(bool val) {
    agreedToTerms.value = val;
  }

  void goToProfileLocation() {
    currentStep.value = 2;
    Get.toNamed(AppRoutes.shopkeeperProfileLocation);
  }

  void goToDeliveryMenu() {
    currentStep.value = 3;
    Get.toNamed(AppRoutes.shopkeeperDeliveryMenu);
  }

  void goToDocuments() {
    currentStep.value = 4;
    Get.toNamed(AppRoutes.shopkeeperDocuments);
  }

  void goToBanking() {
    currentStep.value = 5;
    Get.toNamed(AppRoutes.shopkeeperBanking);
  }

  void goToSuccess() {
    Get.offAllNamed(AppRoutes.shopkeeperSuccess);
  }

  void completeAndGoToDashboard() {
    Get.offAllNamed(AppRoutes.dashboard);
  }
}
