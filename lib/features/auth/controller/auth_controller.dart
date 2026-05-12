import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_routes.dart';

class AuthController extends GetxController {

  // LOGIN CONTROLLERS
  final loginEmailController =
      TextEditingController();

  final loginPasswordController =
      TextEditingController();

  // SIGNUP CONTROLLERS
  final signupNameController =
      TextEditingController();

  final signupEmailController =
      TextEditingController();

  final signupPhoneController =
      TextEditingController();

  final signupPasswordController =
      TextEditingController();

  final signupConfirmPasswordController =
      TextEditingController();

  // FORGOT PASSWORD
  final forgotEmailController =
      TextEditingController();

  // UI VARIABLES
  final isLoading = false.obs;

  final obscurePassword = true.obs;

  final rememberMe = false.obs;

  final timer = 30.obs;

  // LOGIN
  Future<void> login() async {

    try {

      isLoading.value = true;

      await Future.delayed(
        const Duration(seconds: 1),
      );

      Get.offAllNamed(AppRoutes.home);

    } catch (e) {

      Get.snackbar(
        'Login Failed',
        e.toString(),
      );

    } finally {

      isLoading.value = false;
    }
  }

  // SIGNUP
  Future<void> signup() async {

    try {

      isLoading.value = true;

      await Future.delayed(
        const Duration(seconds: 1),
      );

      Get.toNamed(AppRoutes.otp);

    } catch (e) {

      Get.snackbar(
        'Signup Failed',
        e.toString(),
      );

    } finally {

      isLoading.value = false;
    }
  }

  // FORGOT PASSWORD
  Future<void> forgotPassword() async {

    Get.snackbar(
      'Success',
      'Password reset feature disabled',
    );
  }

  // VERIFY OTP
  void verifyOtp() {

    Get.snackbar(
      'Success',
      'OTP Verified',
    );

    Get.offAllNamed(AppRoutes.home);
  }

  // RESEND OTP
  void resendOtp() {

    Get.snackbar(
      'OTP',
      'OTP Resent Successfully',
    );
  }

  // LOGOUT
  Future<void> logout() async {

    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {

    loginEmailController.dispose();

    loginPasswordController.dispose();

    signupNameController.dispose();

    signupEmailController.dispose();

    signupPhoneController.dispose();

    signupPasswordController.dispose();

    signupConfirmPasswordController.dispose();

    forgotEmailController.dispose();

    super.onClose();
  }
}