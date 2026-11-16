/// Centralized, production-grade validation utilities for all MetKart Vendor forms.
class AppValidators {
  AppValidators._();

  /// Validates that a required text field is not empty.
  static String? validateRequired(String? value, [String fieldName = 'This field']) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Validates a standard 10-digit Indian mobile number.
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    }
    final cleaned = value.replaceAll(RegExp(r'\D'), '');
    if (cleaned.length != 10) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }

  /// Validates standard email address format.
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email address is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  /// Validates password with configurable minimum length.
  static String? validatePassword(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  /// Validates that confirm password matches original password.
  static String? validateConfirmPassword(String? value, String? originalPassword) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != originalPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  /// Validates 6-digit Indian PIN code.
  static String? validatePincode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Pincode is required';
    }
    final pincodeRegex = RegExp(r'^[1-9][0-9]{5}$');
    if (!pincodeRegex.hasMatch(value.trim())) {
      return 'Enter a valid 6-digit pincode';
    }
    return null;
  }

  /// Validates 15-character Indian GSTIN format.
  static String? validateGst(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'GST number is required';
    }
    final gstRegex = RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
    if (!gstRegex.hasMatch(value.trim().toUpperCase())) {
      return 'Enter a valid 15-character GSTIN (e.g. 22AAAAA0000A1Z5)';
    }
    return null;
  }

  /// Validates 10-character Indian PAN card format.
  static String? validatePan(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'PAN number is required';
    }
    final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    if (!panRegex.hasMatch(value.trim().toUpperCase())) {
      return 'Enter a valid 10-character PAN (e.g. ABCDE1234F)';
    }
    return null;
  }

  /// Validates 14-digit Indian FSSAI food license number.
  static String? validateFssai(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'FSSAI license number is required';
    }
    final fssaiRegex = RegExp(r'^[0-9]{14}$');
    if (!fssaiRegex.hasMatch(value.trim())) {
      return 'Enter a valid 14-digit FSSAI number';
    }
    return null;
  }

  /// Validates 12-digit Indian Aadhaar number.
  static String? validateAadhaar(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Aadhaar number is required';
    }
    final cleaned = value.replaceAll(RegExp(r'\s|-'), '');
    if (!RegExp(r'^[2-9][0-9]{11}$').hasMatch(cleaned)) {
      return 'Enter a valid 12-digit Aadhaar number';
    }
    return null;
  }

  /// Validates Indian bank account number (9 to 18 digits).
  static String? validateAccountNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Account number is required';
    }
    final cleaned = value.replaceAll(RegExp(r'\s|-'), '');
    if (!RegExp(r'^[0-9]{9,18}$').hasMatch(cleaned)) {
      return 'Enter a valid 9 to 18-digit bank account number';
    }
    return null;
  }

  /// Validates 11-character Indian IFSC code (4 letters, '0', 6 alphanumeric).
  static String? validateIfsc(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'IFSC code is required';
    }
    final ifscRegex = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
    if (!ifscRegex.hasMatch(value.trim().toUpperCase())) {
      return 'Enter a valid 11-character IFSC code (e.g. HDFC0001234)';
    }
    return null;
  }

  /// Validates that a string is a positive number.
  static String? validatePositiveNumber(String? value, [String fieldName = 'Amount']) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'Enter a valid positive $fieldName';
    }
    return null;
  }
}
