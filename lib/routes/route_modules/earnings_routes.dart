import 'package:get/get.dart';
import '../app_routes.dart';
import '../../features/earnings/bindings/earnings_binding.dart';
import '../../features/earnings/presentation/screens/account_linked_success_screen.dart';
import '../../features/earnings/presentation/screens/add_bank_account_screen.dart';
import '../../features/earnings/presentation/screens/earnings_screen.dart';
import '../../features/earnings/presentation/screens/select_bank_account_screen.dart';
import '../../features/earnings/presentation/screens/withdrawal_details_screen.dart';

/// Routes configuration for Earnings & Payout feature.
class EarningsRoutes {
  EarningsRoutes._();

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.earnings,
      page: () => const EarningsScreen(),
      binding: EarningsBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.withdrawalDetails,
      page: () => const WithdrawalDetailsScreen(),
      binding: EarningsBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.selectBankAccount,
      page: () => const SelectBankAccountScreen(),
      binding: EarningsBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.addBankAccount,
      page: () => const AddBankAccountScreen(),
      binding: EarningsBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.accountLinkedSuccess,
      page: () => const AccountLinkedSuccessScreen(),
      binding: EarningsBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
  ];
}
