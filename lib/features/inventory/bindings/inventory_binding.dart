import 'package:get/get.dart';
import '../controllers/inventory_controller.dart';

/// GetX dependency injection binding for Inventory & Products feature.
class InventoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InventoryController>(() => InventoryController());
  }
}
