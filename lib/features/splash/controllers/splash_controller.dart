import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:metkart_vendor/features/api/pre.service.dart';
import 'package:metkart_vendor/routes/app_routes.dart' show AppRoutes;

class SplashController extends GetxController {
  /// Handler when user taps the Start button.
  void onStartPressed() {
    final token = PrefService.getString(PrefService.token);

    if (token.isNotEmpty) {
      // Token exists - Navigate to Home
      Get.offAllNamed(AppRoutes.home);
    } else {
      // Token does not exist - Navigate to Login
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
