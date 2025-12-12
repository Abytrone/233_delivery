import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/auth_controller.dart';
import 'package:_233_delivery/app/widgets/aby_button.dart';
import 'package:_233_delivery/app/widgets/aby_text_field.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';

class SignUpView extends GetView<AuthController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AuthController());
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo/Icon
              Container(
                height: 80,
                width: 80,
                margin: const EdgeInsets.only(bottom: 24),
                child: const Icon(
                  Icons.local_shipping,
                  size: 60,
                  color: Colors.amber,
                ),
              ),

              Text(
                "Create your Account",
                style: Get.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),

              AbyTextField(
                hintText: "Full Name",
                prefixIcon: Icons.person_outline,
                controller: controller.signupNameController,
              ),
              const SizedBox(height: 16),
              AbyTextField(
                hintText: "Email",
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                controller: controller.signupEmailController,
              ),
              const SizedBox(height: 16),
              AbyTextField(
                hintText: "Phone Number",
                prefixIcon: Icons.phone_android_outlined,
                keyboardType: TextInputType.phone,
                controller: controller.signupPhoneController,
              ),
              const SizedBox(height: 16),
              AbyTextField(
                hintText: "Password",
                prefixIcon: Icons.lock_outline,
                obscureText: true,
                controller: controller.signupPasswordController,
              ),

              const SizedBox(height: 30),

              Obx(
                () => AbyButton(
                  text: "Sign Up",
                  onPressed: controller.signup,
                  isLoading: controller.isLoading.value,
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
                    "Already have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () => Get.offNamed(Routes.SIGN_IN),
                    child: Text(
                      "Sign in",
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
