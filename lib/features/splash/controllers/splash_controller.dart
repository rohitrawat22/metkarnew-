import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

/// Controller for splash screen interactions and initial journey routing.
class SplashController extends GetxController {
  /// Handler when user taps the Start button.
  void onStartPressed() {
    Get.toNamed(AppRoutes.login);
  }
}
