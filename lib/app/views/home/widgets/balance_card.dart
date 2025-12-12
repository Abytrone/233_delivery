import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/home_controller.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class BalanceCard extends GetView<HomeController> {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final numberFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 0);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24.0),
      padding: const EdgeInsets.all(24.0),
      height: 200,
      decoration: BoxDecoration(
        color: Get.theme.primaryColor,
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Get.theme.primaryColor,
            Get.theme.primaryColor.withValues(alpha: 0.8),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Andrew Ainsley",
                    style: TextStyle(
                      color: Colors.black, // Changed to Black for contrast
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "•••• •••• •••• 3629",
                    style: TextStyle(
                      color: Colors.black.withValues(
                        alpha: 0.8,
                      ), // Changed to Black
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
              // Payment Icons (Simplified for now)
              Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/visa-svgrepo-com.svg',
                    width: 50,
                  ),
                  const SizedBox(width: 8),
                  // Mastercard circles
                  SvgPicture.asset(
                    'assets/icons/mastercard-svgrepo-com.svg',
                    width: 50,
                  ),
                ],
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your balance",
                    style: TextStyle(
                      color: Colors.black.withValues(
                        alpha: 0.8,
                      ), // Changed to Black
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(
                    () => Text(
                      numberFormat.format(controller.balance.value),
                      style: const TextStyle(
                        color: Colors.black, // Changed to Black
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(
                  Iconsax.import_25,
                  size: 16,
                  color: Get.theme.primaryColor, // Amber icon
                ),
                label: Text(
                  "Top Up",
                  style: TextStyle(
                    color: Get.theme.primaryColor, // Amber text
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black, // Black background
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
