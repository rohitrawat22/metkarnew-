import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

/// GetX dependency injection binding for Authentication feature.
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
