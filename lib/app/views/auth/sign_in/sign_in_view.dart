import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/auth_controller.dart';
import 'package:_233_delivery/app/widgets/aby_button.dart';
import 'package:_233_delivery/app/widgets/aby_text_field.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';
import 'package:iconsax/iconsax.dart';

class SignInView extends GetView<AuthController> {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AuthController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              const Text(
                "Let's Sign You In",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Welcome back, you've been missed!",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 40),
              const Text(
                "Email Address",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              AbyTextField(
                hintText: "Enter your email",
                prefixIcon: Iconsax.sms,
                controller: controller.emailController,
              ),
              const SizedBox(height: 20),
              const Text(
                "Password",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              AbyTextField(
                hintText: "Enter your password",
                prefixIcon: Iconsax.lock,
                obscureText: true,
                controller: controller.passwordController,
              ),
              const SizedBox(height: 16),
              Obx(
                () => AbyButton(
                  text: "Sign In",
                  onPressed: controller.login,
                  isLoading: controller.isLoading.value,
                ),
              ),

              const SizedBox(height: 24),
              TextButton(
                onPressed: () {}, // Forgot password
                child: Text(
                  "Forgot the password?",
                  style: TextStyle(
                    color: Get.theme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey[300])),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "or continue with",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey[300])),
                ],
              ),
              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Mini social buttons (just icons in boxes)
                  _buildSocialIcon("assets/icons/facebook.svg"),
                  _buildSocialIcon("assets/icons/google.svg"),
                  _buildSocialIcon("assets/icons/apple.svg"),
                ],
              ),

              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () => Get.offNamed(Routes.SIGN_UP),
                    child: Text(
                      "Sign up",
                      style: TextStyle(
                        color: Get.theme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialIcon(String iconPath) {
    bool isDark = Get.isDarkMode;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F222A) : Colors.transparent,
        border: Border.all(
          color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: SvgPicture.asset(iconPath, width: 30, height: 30),
    );
  }
}
