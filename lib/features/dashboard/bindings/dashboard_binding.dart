import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';

/// GetX dependency injection binding for Vendor Dashboard feature.
class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
  }
}
