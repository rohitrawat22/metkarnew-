import 'package:get/get.dart';
import '../app_routes.dart';
import '../../features/orders/bindings/orders_binding.dart';
import '../../features/orders/presentation/screens/new_order_detail_screen.dart';
import '../../features/orders/presentation/screens/order_prepared_detail_screen.dart';
import '../../features/orders/presentation/screens/orders_screen.dart';

/// Routes configuration for Orders feature.
class OrdersRoutes {
  OrdersRoutes._();

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.orders,
      page: () => const OrdersScreen(),
      binding: OrdersBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.orderPreparedDetail,
      page: () => const OrderPreparedDetailScreen(),
      binding: OrdersBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.newOrderDetail,
      page: () => const NewOrderDetailScreen(),
      binding: OrdersBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
  ];
}
