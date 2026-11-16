import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

/// Centralized UI and interaction helper utilities (Snackbars, Modals, Haptics).
class UiHelpers {
  UiHelpers._();

  /// Triggers a subtle light haptic feedback impact.
  static void lightHaptic() {
    HapticFeedback.lightImpact();
  }

  /// Displays a consistent, stylized GetX SnackBar.
  static void showSnackBar({
    required String title,
    required String message,
    bool isError = false,
    Duration? duration,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? AppColors.error : AppColors.brandGreenDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16.0),
      borderRadius: 12.0,
      duration: duration ?? AppConstants.snackBarDuration,
    );
  }

  /// Displays a positive success SnackBar in brand dark green.
  static void showSuccess(String title, String message) {
    showSnackBar(title: title, message: message, isError: false);
  }

  /// Displays an alert/error SnackBar in brand error red.
  static void showError(String title, String message) {
    showSnackBar(title: title, message: message, isError: true);
  }

  /// Displays a confirmation dialog matching MetKart style.
  static Future<bool?> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    bool isDestructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
        ),
        content: Text(
          message,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              cancelLabel,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isDestructive ? AppColors.error : AppColors.brandGreenDark,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }
}
