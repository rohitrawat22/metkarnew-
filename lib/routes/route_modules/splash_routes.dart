import 'package:get/get.dart';
import 'package:metkart_vendor/features/auth/bindings/auth_binding.dart';
import 'package:metkart_vendor/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:metkart_vendor/features/inventory/bindings/inventory_binding.dart';
import 'package:metkart_vendor/features/inventory/controllers/inventory_controller.dart';
import 'package:metkart_vendor/features/inventory/presentation/screens/inventory_screen.dart';

import '../app_routes.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/splash/bindings/splash_binding.dart';

/// Routes configuration for Splash feature.
class SplashRoutes {
  SplashRoutes._();

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const InventoryScreen(),
      binding: InventoryBinding(),

      transition: Transition.fadeIn,
    ),
  ];
}
