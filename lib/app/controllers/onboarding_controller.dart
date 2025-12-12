import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';
import 'package:get_storage/get_storage.dart';

class OnboardingContent {
  final String title;
  final String
  image; // Just string for now, we'll use Icons or Colors as placeholders

  OnboardingContent({required this.title, required this.image});
}

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;

  bool get isLastPage => currentPage.value == contents.length - 1;

  void nextPage() => next();

  final List<OnboardingContent> contents = [
    OnboardingContent(
      title: "The best app for trying shipping & delivery in this century",
      image: "assets/images/onboarding_1.svg",
    ),
    OnboardingContent(
      title: "You are our priority, shipping fast, easy and safe",
      image: "assets/images/onboarding_2.svg",
    ),
    OnboardingContent(
      title: "Welcome to 233 Delivery and enjoy our service",
      image: "assets/images/onboarding_3.svg",
    ),
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void next() {
    if (currentPage.value < contents.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      _completeOnboarding();
    }
  }

  void skip() {
    _completeOnboarding();
  }

  void _completeOnboarding() {
    final box = GetStorage();
    box.write('has_seen_onboarding', true);
    Get.offAllNamed(Routes.WELCOME);
  }
}
