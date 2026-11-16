import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';

/// GetX controller managing state and step progression for Mechanic onboarding flow.
class MechanicController extends GetxController {
  final RxInt currentStep = 1.obs;
  final RxBool offersDoorstepService = true.obs;
  final RxBool hasTowingVan = false.obs;
  final RxList<String> selectedServices = <String>[].obs;

  void toggleDoorstepService(bool val) => offersDoorstepService.value = val;
  void toggleTowingVan(bool val) => hasTowingVan.value = val;

  void toggleService(String serviceId) {
    if (selectedServices.contains(serviceId)) {
      selectedServices.remove(serviceId);
    } else {
      selectedServices.add(serviceId);
    }
  }

  void goToInformation() {
    currentStep.value = 2;
    Get.toNamed(AppRoutes.mechanicInformation);
  }

  void goToServiceMenu() {
    currentStep.value = 3;
    Get.toNamed(AppRoutes.mechanicServiceMenu);
  }

  void goToDocuments() {
    currentStep.value = 4;
    Get.toNamed(AppRoutes.mechanicDocuments);
  }

  void goToSuccess() {
    currentStep.value = 5;
    Get.offAllNamed(AppRoutes.mechanicSuccess);
  }

  void completeAndGoToDashboard() {
    Get.offAllNamed(AppRoutes.dashboard);
  }
}
