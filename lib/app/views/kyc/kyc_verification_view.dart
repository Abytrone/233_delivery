import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/kyc_controller.dart';
import 'package:_233_delivery/app/widgets/aby_button.dart';
import 'package:iconsax/iconsax.dart';

class KYCVerificationView extends GetView<KYCController> {
  const KYCVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure controller is initialized if not using bindings
    // But we will use bindings.
    return Scaffold(
      appBar: AppBar(title: const Text('ID Verification')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Verify your identity',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Upload a valid government-issued ID to unlock all features and ensure smooth customs clearance.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),

              const Text(
                "Select ID Type",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Obx(
                  () => DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: controller.selectedIdType.value,
                      isExpanded: true,
                      items: controller.idTypes.map((String type) {
                        return DropdownMenuItem<String>(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: controller.isLoading.value
                          ? null
                          : controller.setIdType,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Front Image
              _buildImageUploadArea(title: "Front of ID", isFront: true),

              const SizedBox(height: 16),

              // Back Image (Conditional logic inside widget or just show for both for now)
              Obx(
                () => controller.selectedIdType.value == 'Ghana Card'
                    ? _buildImageUploadArea(title: "Back of ID", isFront: false)
                    : const SizedBox.shrink(),
              ),

              const SizedBox(height: 32),

              Obx(
                () => AbyButton(
                  text: "Submit Documents",
                  onPressed: controller.submitKYC,
                  isLoading: controller.isLoading.value,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageUploadArea({required String title, required bool isFront}) {
    final isDark = Get.isDarkMode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () =>
              controller.isLoading.value ? null : controller.pickImage(isFront),
          child: Obx(() {
            final path = isFront
                ? controller.frontImagePath.value
                : controller.backImagePath.value;
            return Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1F222A) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark ? Colors.grey.shade800 : Colors.grey.shade300,
                  style: BorderStyle.solid,
                ),
                image: path.isNotEmpty
                    ? DecorationImage(
                        image: FileImage(File(path)),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: path.isEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Iconsax.camera,
                          size: 40,
                          color: isDark
                              ? Colors.grey.shade600
                              : Colors.grey.shade400,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap to upload',
                          style: TextStyle(
                            color: isDark
                                ? Colors.grey.shade500
                                : Colors.grey.shade500,
                          ),
                        ),
                      ],
                    )
                  : null, // Image is in decoration
            );
          }),
        ),
        Obx(() {
          final path = isFront
              ? controller.frontImagePath.value
              : controller.backImagePath.value;
          if (path.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                onTap: () => controller.pickImage(isFront),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Iconsax.refresh,
                      size: 16,
                      color: Get.theme.primaryColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "Change Image",
                      style: TextStyle(color: Get.theme.primaryColor),
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }
}
