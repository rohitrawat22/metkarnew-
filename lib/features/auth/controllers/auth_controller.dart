import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/api/dio.client.dart';
import 'package:metkart_vendor/features/api/dio.errro.dart';
import 'package:metkart_vendor/features/api/pre.service.dart';
import 'package:metkart_vendor/features/api/toast.dart';

import '../../../routes/app_routes.dart';

/// GetX controller managing authentication state, OTP timers, and credentials.
class AuthController extends GetxController {
  final emailController = TextEditingController();
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> otpFocusNodes = List.generate(6, (_) => FocusNode());

  final RxBool isLoading = false.obs;
  final RxInt resendTimer = 45.obs;
  DioClient _dioClient = DioClient();
  final RxBool canResend = false.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    // Retrieve email from arguments if passed
    if (Get.arguments is Map && Get.arguments['email'] != null) {
      emailController.text = Get.arguments['email'] as String;
      startResendTimer();
    }
  }

  void startResendTimer() {
    resendTimer.value = 45;
    canResend.value = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendTimer.value > 0) {
        resendTimer.value--;
      } else {
        canResend.value = true;
        timer.cancel();
      }
    });
  }

  String get formattedTimer {
    final minutes = (resendTimer.value ~/ 60).toString().padLeft(2, '0');
    final seconds = (resendTimer.value % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// Send OTP action
  Future<void> sendOtp() async {
    final email = emailController.text.trim();
    if (email.isEmpty || !GetUtils.isEmail(email)) {
      Get.snackbar(
        'Invalid Email',
        'Please enter a valid email address.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isLoading.value = true;
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 600));
    isLoading.value = false;

    // Navigate to OTP verification screen
    Get.toNamed(AppRoutes.verifyOtp, arguments: {'email': email});
  }

  /// Verify OTP action
  Future<void> verifyOtp({required String mail}) async {
    try {
      final otp = otpControllers.map((c) => c.text.trim()).join();

      if (otp.length != 6) {
        AppToast.failed("Please enter all 6 digits of the verification code.");
        return;
      }

      final res = await _dioClient.post(
        "/api/vendor/auth/verify-otp",
        data: {"otp": otp, "email": mail},
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        AppToast.success(res.data['message'] ?? "OTP verified successfully.");
        PrefService.setString(PrefService.token, res.data['token']);
        if (Get.arguments is Map && Get.arguments['isReset'] == true) {
          Get.toNamed(AppRoutes.resetPassword);
          return;
        }

        Get.offAllNamed(AppRoutes.startJourney);
      } else {
        throw Exception(res.data['message'] ?? "OTP verification failed.");
      }
    } on DioException catch (e) {
      AppToast.failed(AppDioErrorHandler.getErrorMessage(e));
    } catch (e) {
      AppToast.failed(e.toString());
    } finally {}
  }

  /// Resend OTP action
  void resendOtp() {
    if (!canResend.value) return;
    for (var controller in otpControllers) {
      controller.clear();
    }
    if (otpFocusNodes.isNotEmpty) {
      otpFocusNodes[0].requestFocus();
    }
    startResendTimer();
    Get.snackbar(
      'OTP Resent',
      'A new verification code has been sent to ${emailController.text}.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white,
      colorText: Colors.black,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    emailController.dispose();
    for (var c in otpControllers) {
      c.dispose();
    }
    for (var f in otpFocusNodes) {
      f.dispose();
    }
    super.onClose();
  }
}
