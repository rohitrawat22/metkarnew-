import '../../../../core/utils/app_validators.dart';

/// Centralized, reusable form field validators for MetKart Vendor registration flows.
/// Delegates directly to [AppValidators] for app-wide consistency.
class RegistrationValidators {
  RegistrationValidators._();

  /// Validates that a required text field is not empty.
  static String? validateRequired(String? value, String fieldName) =>
      AppValidators.validateRequired(value, fieldName);

  /// Validates a 10-digit Indian mobile number.
  static String? validatePhone(String? value) =>
      AppValidators.validatePhone(value);

  /// Validates standard email address format.
  static String? validateEmail(String? value) =>
      AppValidators.validateEmail(value);

  /// Validates 6-digit Indian PIN code.
  static String? validatePincode(String? value) =>
      AppValidators.validatePincode(value);

  /// Validates 15-character Indian GSTIN format.
  static String? validateGst(String? value) =>
      AppValidators.validateGst(value);

  /// Validates 10-character Indian PAN card format.
  static String? validatePan(String? value) =>
      AppValidators.validatePan(value);

  /// Validates 14-digit Indian FSSAI food license number.
  static String? validateFssai(String? value) =>
      AppValidators.validateFssai(value);

  /// Validates 12-digit Indian Aadhaar number.
  static String? validateAadhaar(String? value) =>
      AppValidators.validateAadhaar(value);
}
