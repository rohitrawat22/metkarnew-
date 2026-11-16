import 'package:get/get.dart';
import '../controllers/orders_controller.dart';

/// GetX dependency injection binding for Orders feature.
class OrdersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrdersController>(() => OrdersController());
  }
}
