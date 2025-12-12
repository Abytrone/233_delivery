import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';

class OrderCard extends StatelessWidget {
  final Map<String, dynamic> order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    // Extract helpers
    final bool isCompleted = order['status'] == "Completed";
    final bool isFromMe =
        (order['is_from_me'] == "true") || (order['is_from_me'] == true);
    final String orderId = order['id'] ?? "Unknown";

    return GestureDetector(
      onTap: () => Get.toNamed(Routes.ORDER_DETAILS, arguments: order),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: context.isDarkMode
                ? Colors.grey.shade800
                : Colors.grey.shade200,
          ),
        ),
        child: Column(
          children: [
            // Header Row
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Get.theme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    isCompleted ? Iconsax.tick_circle : Iconsax.box_time,
                    color: Get.theme.primaryColor,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        orderId,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order['status_detail'] ?? "Status detail",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? Get.theme.primaryColor
                        : Get.theme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    order['status'] ?? "Pending",
                    style: TextStyle(
                      color: isCompleted
                          ? Colors.black
                          : Get.theme.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Buttons Row - Logic based on User Requirements
            // 1. "From Me" -> Always show Receipt (implied).  Track if !Completed.
            // 2. "To Me" -> No Receipt. Track if !Completed.

            // So we have two potential buttons: Receipt and Track.
            // Receipt Condition: isFromMe == true
            // Track Condition: !isCompleted && (isFromMe || !isFromMe aka always if not completed)
            // Wait, rules:
            // "Orders from me can be tracked only if the status is not completed"
            // "Orders to me only have the track only if the order has not been completed"
            // So Track Condition: !isCompleted.
            if (isFromMe || !isCompleted)
              Row(
                children: [
                  // Receipt Button (From Me Only)
                  if (isFromMe)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () =>
                            Get.toNamed(Routes.RECEIPT, arguments: order),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Get.theme.primaryColor,
                          side: BorderSide(color: Get.theme.primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          "View E-Receipt",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                  // Spacer if both buttons exist
                  if (isFromMe && !isCompleted) const SizedBox(width: 12),

                  // Track Button (If not completed)
                  if (!isCompleted)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.toNamed(Routes.TRACKING_DETAILS);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Get.theme.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          "Track",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
