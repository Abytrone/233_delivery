import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';

class AuthController extends GetxController {
  // Login Controllers
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  // Signup Controllers
  final signupNameController =
      TextEditingController(); // Or Separate First/Last if needed
  final signupEmailController = TextEditingController();
  final signupPasswordController = TextEditingController();
  final signupPhoneController = TextEditingController();

  // Toggles
  final rememberMe = false.obs;
  final isLoading = false.obs;

  TextEditingController get emailController => loginEmailController;
  TextEditingController get passwordController => loginPasswordController;

  @override
  void onClose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();
    signupNameController.dispose();
    signupEmailController.dispose();
    signupPasswordController.dispose();
    signupPhoneController.dispose();
    super.onClose();
  }

  void login() {
    // TODO: Implement actual API Login
    // Validate inputs
    if (loginEmailController.text.isNotEmpty &&
        loginPasswordController.text.isNotEmpty) {
      isLoading.value = true;
      Future.delayed(const Duration(seconds: 2), () {
        isLoading.value = false;
        Get.snackbar(
          "Success",
          "Logged in successfully (Mock)",
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAllNamed(Routes.MAIN);
      });
      // Navigate to Home
    } else {
      Get.snackbar(
        "Error",
        "Please fill in all fields",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void signup() {
    // TODO: Implement actual API Signup
    if (signupEmailController.text.isNotEmpty &&
        signupPasswordController.text.isNotEmpty) {
      isLoading.value = true;
      Future.delayed(const Duration(seconds: 2), () {
        isLoading.value = false;
        Get.snackbar(
          "Success",
          "Account created successfully (Mock)",
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAllNamed(Routes.MAIN);
      });
      // Navigate to Home or Login
    } else {
      Get.snackbar(
        "Error",
        "Please fill in all fields",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
