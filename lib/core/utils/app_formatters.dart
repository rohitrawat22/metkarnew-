import '../constants/app_constants.dart';

/// Centralized data formatters for currency, dates, numbers, and masked strings.
class AppFormatters {
  AppFormatters._();

  /// Formats a numeric value into standard Indian currency with the ₹ symbol (e.g. `₹40,850`).
  static String currency(num? amount, {int decimalDigits = 0}) {
    if (amount == null) return '${AppConstants.currencySymbol}0';
    final parts = amount.toStringAsFixed(decimalDigits).split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    // Indian numbering format: 3 digits, then groups of 2 digits
    String formattedInteger;
    if (integerPart.length <= 3) {
      formattedInteger = integerPart;
    } else {
      final lastThree = integerPart.substring(integerPart.length - 3);
      final remaining = integerPart.substring(0, integerPart.length - 3);
      final withCommas = remaining.replaceAllMapped(
        RegExp(r'(\d)(?=(\d\d)+$)'),
        (Match m) => '${m[1]},',
      );
      formattedInteger = '$withCommas,$lastThree';
    }

    return '${AppConstants.currencySymbol}$formattedInteger$decimalPart';
  }

  /// Formats a numeric value into compact representation (e.g. `12.5k` or `₹40.8k`).
  static String compactCurrency(num? amount, {bool includeSymbol = true}) {
    if (amount == null) return includeSymbol ? '${AppConstants.currencySymbol}0' : '0';
    final prefix = includeSymbol ? AppConstants.currencySymbol : '';

    if (amount >= 10000000) {
      return '$prefix${(amount / 10000000).toStringAsFixed(1)}Cr';
    } else if (amount >= 100000) {
      return '$prefix${(amount / 100000).toStringAsFixed(1)}L';
    } else if (amount >= 1000) {
      return '$prefix${(amount / 1000).toStringAsFixed(1)}k';
    }
    return '$prefix$amount';
  }

  /// Formats a standard 10-digit mobile number with country code (e.g. `+91 98765 43210`).
  static String formatPhone(String? phone, {String countryCode = '+91'}) {
    if (phone == null || phone.isEmpty) return '';
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    final cleanNumber = digits.length > 10 ? digits.substring(digits.length - 10) : digits;

    if (cleanNumber.length == 10) {
      return '$countryCode ${cleanNumber.substring(0, 5)} ${cleanNumber.substring(5)}';
    }
    return phone;
  }

  /// Masks phone number showing only last 4 digits (e.g. `•••• •••• 4321`).
  static String maskPhone(String? phone) {
    if (phone == null || phone.isEmpty) return '•••• •••• ••••';
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length >= 4) {
      final lastFour = digits.substring(digits.length - 4);
      return '•••• •••• $lastFour';
    }
    return phone;
  }

  /// Masks bank account number showing only last 4 digits (e.g. `•••• •••• •••• 9754`).
  static String maskAccountNumber(String? accountNumber) {
    if (accountNumber == null || accountNumber.isEmpty) {
      return '•••• •••• •••• ••••';
    }
    final digits = accountNumber.replaceAll(RegExp(r'\s'), '');
    if (digits.length >= 4) {
      final lastFour = digits.substring(digits.length - 4);
      return '•••• •••• •••• $lastFour';
    }
    return accountNumber;
  }

  /// Formats DateTime into a readable string (e.g. `24 Oct 2026`).
  static String formatDate(DateTime? date) {
    if (date == null) return '';
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${date.day.toString().padLeft(2, '0')} ${months[date.month - 1]} ${date.year}';
  }

  /// Formats DateTime into date + time (e.g. `24 Oct 2026, 11:30 AM`).
  static String formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return '';
    final dateStr = formatDate(dateTime);
    final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    final minuteStr = dateTime.minute.toString().padLeft(2, '0');
    return '$dateStr, $hour:$minuteStr $period';
  }

  /// Capitalizes the first letter of a string.
  static String capitalize(String? text) {
    if (text == null || text.isEmpty) return '';
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }
}
