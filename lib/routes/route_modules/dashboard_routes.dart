import 'package:get/get.dart';
import '../app_routes.dart';
import '../../features/dashboard/bindings/dashboard_binding.dart';
import '../../features/dashboard/presentation/screens/main_dashboard_screen.dart';

/// Routes configuration for Main Dashboard feature.
class DashboardRoutes {
  DashboardRoutes._();

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const MainDashboardScreen(),
      binding: DashboardBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: '/home',
      page: () => const MainDashboardScreen(),
      binding: DashboardBinding(),
      transition: Transition.fadeIn,
    ),
  ];
}
