import 'package:get/get.dart';
import 'app_routes.dart';
import 'route_modules/splash_routes.dart';
import 'route_modules/auth_routes.dart';
import 'route_modules/dashboard_routes.dart';
import 'route_modules/inventory_routes.dart';
import 'route_modules/orders_routes.dart';
import 'route_modules/earnings_routes.dart';
import 'route_modules/registration_routes.dart';

export 'app_routes.dart';

/// Centralized application pages aggregator combining all feature route modules.
class AppPages {
  AppPages._();

  static const initial = AppRoutes.splash;

  static final List<GetPage> routes = [
    ...SplashRoutes.routes,
    ...AuthRoutes.routes,
    ...DashboardRoutes.routes,
    ...InventoryRoutes.routes,
    ...OrdersRoutes.routes,
    ...EarningsRoutes.routes,
    ...RegistrationRoutes.routes,
  ];
}
