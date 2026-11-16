export 'app_pages.dart';

/// Centralized route name constants for the MetKart Vendor application.
abstract class AppRoutes {
  // Splash & Onboarding
  static const String splash = '/splash';
  static const String startJourney = '/start-journey';

  // Auth Routes
  static const String login = '/login';
  static const String verifyOtp = '/verify-otp';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String resetSuccess = '/reset-success';
  static const String register = '/register';
  static const String registerVerifyOtp = '/register-verify-otp';

  // Mechanic Registration
  static const String mechanicRegistration = '/mechanic-registration';
  static const String mechanicInformation = '/mechanic-information';
  static const String mechanicServiceMenu = '/mechanic-service-menu';
  static const String mechanicDocuments = '/mechanic-documents';
  static const String mechanicSuccess = '/mechanic-success';

  // Shopkeeper Registration
  static const String shopkeeperRegistration = '/shopkeeper-registration';
  static const String shopkeeperProfileLocation = '/shopkeeper-profile-location';
  static const String shopkeeperDeliveryMenu = '/shopkeeper-delivery-menu';
  static const String shopkeeperDocuments = '/shopkeeper-documents';
  static const String shopkeeperBanking = '/shopkeeper-banking';
  static const String shopkeeperSuccess = '/shopkeeper-success';

  // Restaurant Registration
  static const String restaurantRegistration = '/restaurant-registration';
  static const String restaurantInformation = '/restaurant-information';
  static const String restaurantServiceMenu = '/restaurant-service-menu';
  static const String restaurantDocuments = '/restaurant-documents';
  static const String restaurantBanking = '/restaurant-banking';
  static const String restaurantSuccess = '/restaurant-success';

  // Scrap Vendor Registration & Franchise Activation
  static const String scrapVendorRegistration = '/scrap-vendor-registration';
  static const String scrapVendorInquiry = '/scrap-vendor-inquiry';
  static const String scrapVendorAgreement = '/scrap-vendor-agreement';
  static const String scrapVendorDocuments = '/scrap-vendor-documents';
  static const String scrapVendorSuccess = '/scrap-vendor-success';
  static const String scrapVendorInquirySuccess = '/scrap-vendor-inquiry-success';
  static const String scrapVendorKyc = '/scrap-vendor-kyc';
  static const String scrapVendorUploads = '/scrap-vendor-uploads';
  static const String scrapVendorDeposit = '/scrap-vendor-deposit';
  static const String scrapVendorPartner = '/scrap-vendor-partner';

  // Main Dashboard & Home
  static const String dashboard = '/dashboard';
  static const String home = '/dashboard';

  // Inventory & Product Catalog
  static const String inventory = '/inventory';
  static const String editProduct = '/edit-product';
  static const String addProduct = '/add-product';

  // Orders Management
  static const String orders = '/orders';
  static const String orderPreparedDetail = '/order-prepared-detail';
  static const String newOrderDetail = '/new-order-detail';

  // Earnings & Financial Hub
  static const String earnings = '/earnings';
  static const String withdrawalDetails = '/withdrawal-details';
  static const String selectBankAccount = '/select-bank-account';
  static const String addBankAccount = '/add-bank-account';
  static const String accountLinkedSuccess = '/account-linked-success';
}
