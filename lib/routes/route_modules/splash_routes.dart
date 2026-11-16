import 'package:get/get.dart';
import '../app_routes.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/splash/bindings/splash_binding.dart';

/// Routes configuration for Splash feature.
class SplashRoutes {
  SplashRoutes._();

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),
  ];
}
