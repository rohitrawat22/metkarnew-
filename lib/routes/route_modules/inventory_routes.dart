import 'package:get/get.dart';
import '../app_routes.dart';
import '../../features/inventory/bindings/inventory_binding.dart';
import '../../features/inventory/presentation/screens/add_product_screen.dart';
import '../../features/inventory/presentation/screens/edit_product_screen.dart';
import '../../features/inventory/presentation/screens/inventory_screen.dart';

/// Routes configuration for Inventory & Product Management feature.
class InventoryRoutes {
  InventoryRoutes._();

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.inventory,
      page: () => const InventoryScreen(),
      binding: InventoryBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.editProduct,
      page: () => const EditProductScreen(),
      binding: InventoryBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.addProduct,
      page: () => const AddProductScreen(),
      binding: InventoryBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
  ];
}
