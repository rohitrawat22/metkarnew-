import 'package:get/get.dart';
import '../controllers/earnings_controller.dart';

/// GetX dependency injection binding for Earnings & Payouts feature.
class EarningsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EarningsController>(() => EarningsController());
  }
}
