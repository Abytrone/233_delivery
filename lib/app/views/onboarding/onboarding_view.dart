import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/onboarding_controller.dart';
import 'package:_233_delivery/app/widgets/aby_button.dart';
import 'package:_233_delivery/app/theme/app_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingController()); // Initialize controller if not already
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    onPageChanged: controller.onPageChanged,
                    itemCount: controller.contents.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Placeholder for Image
                            Expanded(
                              flex: 3,
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 24),
                                alignment: Alignment.center,
                                child: SvgPicture.asset(
                                  controller.contents[index].image,
                                  height: 300,
                                  placeholderBuilder: (BuildContext context) =>
                                      Container(
                                        padding: const EdgeInsets.all(30.0),
                                        child:
                                            const CircularProgressIndicator(),
                                      ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            // Title
                            Text(
                              controller.contents[index].title,
                              textAlign: TextAlign.center,
                              style: Get.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                // Indicators and Button
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: Column(
                    children: [
                      // Page Indicators
                      Obx(
                        () => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            controller.contents.length,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 8,
                              width: controller.currentPage.value == index
                                  ? 24
                                  : 8,
                              decoration: BoxDecoration(
                                color: controller.currentPage.value == index
                                    ? AppTheme.primaryColor
                                    : Colors.grey[300],
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Obx(
                        () => AbyButton(
                          text: controller.isLastPage ? "Get Started" : "Next",
                          onPressed: controller.nextPage,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // Skip Button
            Positioned(
              top: 16,
              right: 24,
              child: TextButton(
                onPressed: controller.skip,
                child: Text(
                  "Skip",
                  style: GoogleFonts.urbanist(
                    color: Get.theme.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
