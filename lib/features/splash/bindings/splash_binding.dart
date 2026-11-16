import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

/// GetX dependency injection binding for Splash feature.
class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
