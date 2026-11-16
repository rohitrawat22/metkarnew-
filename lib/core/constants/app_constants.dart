/// Centralized business and operational constants for the MetKart Vendor application.
class AppConstants {
  AppConstants._();

  // Application Identity
  static const String appName = 'MetKart Vendor';
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';
  static const String appTagline = 'Empowering Local Vendors & Circular Economy';

  // Currency & Locale
  static const String currencySymbol = '₹';
  static const String defaultCountryCode = '+91';
  static const String defaultLocale = 'en_IN';

  // Support & Contact Information
  static const String supportPhone = '+91 98765 43210';
  static const String supportEmail = 'support@metkart.com';
  static const String supportHours = '9:00 AM - 9:00 PM (Mon-Sat)';
  static const String helpdeskUrl = 'https://metkart.com/vendor-help';

  // Franchise & Registration Constants
  static const double securityDepositAmount = 10000.0;
  static const String securityDepositFormatted = '₹10,000';
  static const int scrapInquiryReviewHours = 24;

  // Animation & UI Durations
  static const Duration splashDelay = Duration(milliseconds: 2500);
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration fastAnimationDuration = Duration(milliseconds: 200);
  static const Duration slowAnimationDuration = Duration(milliseconds: 500);
  static const Duration snackBarDuration = Duration(seconds: 3);
  static const Duration debounceDuration = Duration(milliseconds: 400);

  // Pagination & Lists
  static const int defaultPageSize = 20;
  static const double maxContentWidth = 600.0;
}
