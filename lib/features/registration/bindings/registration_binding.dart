import 'package:get/get.dart';
import '../controllers/registration_controller.dart';
import '../shopkeeper/controllers/shopkeeper_controller.dart';
import '../restaurant/controllers/restaurant_controller.dart';
import '../mechanic/controllers/mechanic_controller.dart';
import '../scrap_vendor/controllers/scrap_vendor_controller.dart';

/// Central GetX binding injecting controllers for all registration flows.
class RegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegistrationController>(() => RegistrationController(), fenix: true);
    Get.lazyPut<ShopkeeperController>(() => ShopkeeperController(), fenix: true);
    Get.lazyPut<RestaurantController>(() => RestaurantController(), fenix: true);
    Get.lazyPut<MechanicController>(() => MechanicController(), fenix: true);
    Get.lazyPut<ScrapVendorController>(() => ScrapVendorController(), fenix: true);
  }
}
