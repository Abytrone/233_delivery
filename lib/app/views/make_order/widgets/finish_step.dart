import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:_233_delivery/app/controllers/make_order_controller.dart';

class FinishStep extends GetView<MakeOrderController> {
  const FinishStep({super.key});

  @override
  Widget build(BuildContext context) {
    final data = controller.formData;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Get.theme.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Iconsax.receipt_2,
                  size: 48,
                  color: Get.theme.primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Order Summary",
                style: GoogleFonts.urbanist(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Review your details below",
                style: GoogleFonts.urbanist(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),

        _buildSectionHeader("Sender Details"),
        _buildInfoCard(
          context,
          icon: Iconsax.user,
          title: data['sender_name'] ?? 'N/A',
          subtitle:
              "${data['sender_phone'] ?? ''}\n${data['sender_address'] ?? ''}\nPickup: ${data['pickup_schedule'] ?? 'Not scheduled'}",
        ),

        const SizedBox(height: 16),
        _buildSectionHeader("Receiver Details"),
        _buildInfoCard(
          context,
          icon: Iconsax.user_tag,
          title: data['receiver_name'] ?? 'N/A',
          subtitle:
              "${data['receiver_email'] ?? ''}\n${data['receiver_phone'] ?? ''}\n${data['receiver_address'] ?? ''}",
        ),

        const SizedBox(height: 16),
        _buildSectionHeader("Package Info"),
        Row(
          children: [
            Expanded(
              child: _buildInfoCard(
                context,
                icon: Iconsax.box,
                title: data['package_type'] ?? 'Box',
                subtitle: "${data['package_weight'] ?? '0'} kg",
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildInfoCard(
                context,
                icon: Iconsax.ship,
                title: data['shipping_method'] ?? 'Sea Freight',
                subtitle: "Shipping Method",
              ),
            ),
          ],
        ),
        if (data['package_description'] != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Get.isDarkMode ? Colors.grey[800] : Colors.grey[50],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Content Description",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data['package_description'] ?? '',
                  style: GoogleFonts.urbanist(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],

        if (data['package_photo'] != null &&
            (data['package_photo'] as List).isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildSectionHeader("Package Photo"),
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: FileImage(
                  File((data['package_photo'] as List<XFile>).first.path),
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],

        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Get.theme.primaryColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Get.theme.primaryColor.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total Estimated",
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black, // Contrast on Amber
                ),
              ),
              Text(
                // Simple static logic based on choice for now
                data['shipping_method'] == 'Air Freight'
                    ? "\$150.00"
                    : "\$50.00",
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w900,
                  fontSize: 24,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.urbanist(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Get.theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Get.theme.cardColor : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Get.isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Get.theme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Get.theme.primaryColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.urbanist(
                    color: Colors.grey,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
