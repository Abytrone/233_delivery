import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/widgets/aby_button.dart';
import 'package:_233_delivery/app/widgets/social_button.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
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
              // Image Placeholder
              SvgPicture.asset(
                "assets/images/welcome.svg",
                height: 200,
                width: 200,
              ),

              Text(
                "Let's you in",
                style: Get.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Get.theme.textTheme.bodyLarge?.color,
                ),
              ),
              const SizedBox(height: 32),

              SocialButton(
                text: "Continue with Facebook",
                icon: SvgPicture.asset(
                  "assets/icons/facebook.svg",
                  width: 24,
                  height: 24,
                ),
                onPressed: () {},
              ),
              SocialButton(
                text: "Continue with Google",
                icon: SvgPicture.asset(
                  "assets/icons/google.svg",
                  width: 24,
                  height: 24,
                ),
                onPressed: () {},
              ),
              SocialButton(
                text: "Continue with Apple",
                icon: SvgPicture.asset(
                  "assets/icons/apple.svg",
                  width: 24,
                  height: 24,
                ),
                onPressed: () {},
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey[300])),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "or",
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey[300])),
                ],
              ),

              const SizedBox(height: 48),

              // Sign In Button
              AbyButton(
                text: "Login",
                onPressed: () => Get.toNamed(Routes.SIGN_IN),
              ),

              const SizedBox(height: 16),

              // Sign Up Button
              AbyButton(
                text: "Create an Account",
                onPressed: () => Get.toNamed(Routes.SIGN_UP),
                backgroundColor: Colors.white,
                textColor: Colors.black,
                variant: AbyButtonVariant.outline,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.toNamed(Routes.SIGN_UP);
                    },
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
}
