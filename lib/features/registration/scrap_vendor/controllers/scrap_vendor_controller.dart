import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';

/// GetX controller managing state and step progression for Scrap Vendor onboarding & franchise activation.
class ScrapVendorController extends GetxController {
  final RxInt currentStep = 1.obs;
  final RxBool hasDigitalWeighingScale = true.obs;
  final RxBool hasCommercialVehicle = true.obs;
  final RxBool agreedToFranchiseAgreement = false.obs;

  void toggleWeighingScale(bool val) => hasDigitalWeighingScale.value = val;
  void toggleCommercialVehicle(bool val) => hasCommercialVehicle.value = val;
  void toggleAgreement(bool val) => agreedToFranchiseAgreement.value = val;

  void goToInquiry() {
    currentStep.value = 2;
    Get.toNamed(AppRoutes.scrapVendorInquiry);
  }

  void goToAgreement() {
    currentStep.value = 3;
    Get.toNamed(AppRoutes.scrapVendorAgreement);
  }

  void goToDocuments() {
    currentStep.value = 4;
    Get.toNamed(AppRoutes.scrapVendorDocuments);
  }

  void goToSuccess() {
    currentStep.value = 5;
    Get.offAllNamed(AppRoutes.scrapVendorSuccess);
  }

  // Franchise activation pipeline methods
  void goToInquirySuccess() => Get.toNamed(AppRoutes.scrapVendorInquirySuccess);
  void goToKyc() => Get.toNamed(AppRoutes.scrapVendorKyc);
  void goToUploads() => Get.toNamed(AppRoutes.scrapVendorUploads);
  void goToDeposit() => Get.toNamed(AppRoutes.scrapVendorDeposit);
  void goToPartner() => Get.offAllNamed(AppRoutes.scrapVendorPartner);

  void completeAndGoToDashboard() {
    Get.offAllNamed(AppRoutes.dashboard);
  }
}
