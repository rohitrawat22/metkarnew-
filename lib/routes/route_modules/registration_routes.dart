import 'package:get/get.dart';
import '../app_routes.dart';
import '../../features/registration/bindings/registration_binding.dart';
import '../../features/registration/common/screens/start_journey_screen.dart';
import '../../features/registration/mechanic/screens/mechanic_documents_screen.dart';
import '../../features/registration/mechanic/screens/mechanic_information_screen.dart';
import '../../features/registration/mechanic/screens/mechanic_registration_screen.dart';
import '../../features/registration/mechanic/screens/mechanic_service_menu_screen.dart';
import '../../features/registration/mechanic/screens/mechanic_success_screen.dart';
import '../../features/registration/restaurant/screens/restaurant_banking_screen.dart';
import '../../features/registration/restaurant/screens/restaurant_documents_screen.dart';
import '../../features/registration/restaurant/screens/restaurant_information_screen.dart';
import '../../features/registration/restaurant/screens/restaurant_registration_screen.dart';
import '../../features/registration/restaurant/screens/restaurant_service_menu_screen.dart';
import '../../features/registration/restaurant/screens/restaurant_success_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_agreement_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_deposit_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_documents_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_inquiry_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_inquiry_success_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_kyc_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_partner_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_registration_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_success_screen.dart';
import '../../features/registration/scrap_vendor/screens/scrap_vendor_uploads_screen.dart';
import '../../features/registration/shopkeeper/screens/shopkeeper_banking_screen.dart';
import '../../features/registration/shopkeeper/screens/shopkeeper_delivery_menu_screen.dart';
import '../../features/registration/shopkeeper/screens/shopkeeper_documents_screen.dart';
import '../../features/registration/shopkeeper/screens/shopkeeper_profile_location_screen.dart';
import '../../features/registration/shopkeeper/screens/shopkeeper_registration_screen.dart';
import '../../features/registration/shopkeeper/screens/shopkeeper_success_screen.dart';

/// Routes configuration for all Vendor Onboarding & Registration flows.
class RegistrationRoutes {
  RegistrationRoutes._();

  static final routes = <GetPage>[
    // Entry / Category Selection
    GetPage(
      name: AppRoutes.startJourney,
      page: () => const StartJourneyScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),

    // Mechanic Flow
    GetPage(
      name: AppRoutes.mechanicRegistration,
      page: () => const MechanicRegistrationScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.mechanicInformation,
      page: () => const MechanicInformationScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.mechanicServiceMenu,
      page: () => const MechanicServiceMenuScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.mechanicDocuments,
      page: () => const MechanicDocumentsScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.mechanicSuccess,
      page: () => const MechanicSuccessScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),

    // Shopkeeper Flow
    GetPage(
      name: AppRoutes.shopkeeperRegistration,
      page: () => const ShopkeeperRegistrationScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.shopkeeperProfileLocation,
      page: () => const ShopkeeperProfileLocationScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.shopkeeperDeliveryMenu,
      page: () => const ShopkeeperDeliveryMenuScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.shopkeeperDocuments,
      page: () => const ShopkeeperDocumentsScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.shopkeeperBanking,
      page: () => const ShopkeeperBankingScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.shopkeeperSuccess,
      page: () => const ShopkeeperSuccessScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),

    // Restaurant Flow
    GetPage(
      name: AppRoutes.restaurantRegistration,
      page: () => const RestaurantRegistrationScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.restaurantInformation,
      page: () => const RestaurantInformationScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.restaurantServiceMenu,
      page: () => const RestaurantServiceMenuScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.restaurantDocuments,
      page: () => const RestaurantDocumentsScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.restaurantBanking,
      page: () => const RestaurantBankingScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.restaurantSuccess,
      page: () => const RestaurantSuccessScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),

    // Scrap Vendor Flow
    GetPage(
      name: AppRoutes.scrapVendorRegistration,
      page: () => const ScrapVendorRegistrationScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorInquiry,
      page: () => const ScrapVendorInquiryScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorAgreement,
      page: () => const ScrapVendorAgreementScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorDocuments,
      page: () => const ScrapVendorDocumentsScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorSuccess,
      page: () => const ScrapVendorSuccessScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorInquirySuccess,
      page: () => const ScrapVendorInquirySuccessScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorKyc,
      page: () => const ScrapVendorKycScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorUploads,
      page: () => const ScrapVendorUploadsScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorDeposit,
      page: () => const ScrapVendorDepositScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.scrapVendorPartner,
      page: () => const ScrapVendorPartnerScreen(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
  ];
}
