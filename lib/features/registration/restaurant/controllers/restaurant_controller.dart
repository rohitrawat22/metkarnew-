import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';

/// GetX controller managing state and step progression for Restaurant onboarding flow.
class RestaurantController extends GetxController {
  final RxInt currentStep = 1.obs;
  final RxBool hasFssai = true.obs;
  final RxBool hasDineIn = true.obs;
  final RxBool hasTakeaway = true.obs;
  final RxBool hasDelivery = true.obs;

  void toggleFssai(bool val) => hasFssai.value = val;
  void toggleDineIn(bool val) => hasDineIn.value = val;
  void toggleTakeaway(bool val) => hasTakeaway.value = val;
  void toggleDelivery(bool val) => hasDelivery.value = val;

  void goToInformation() {
    currentStep.value = 2;
    Get.toNamed(AppRoutes.restaurantInformation);
  }

  void goToSuccess() {
    currentStep.value = 5;
    Get.offAllNamed(AppRoutes.restaurantSuccess);
  }

  void completeAndGoToDashboard() {
    Get.offAllNamed(AppRoutes.dashboard);
  }
}
