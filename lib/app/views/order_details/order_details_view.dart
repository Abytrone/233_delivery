import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    // Get arguments directly as map
    final Map<String, dynamic> order = Get.arguments ?? {};
    final bool isCompleted = order['status'] == "Completed";
    final bool isFromMe = order['is_from_me'] == "true";

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Details",
          style: GoogleFonts.urbanist(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Header
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? Get.theme.primaryColor
                          : Colors.blue.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isCompleted ? Iconsax.tick_circle : Iconsax.box_time,
                      color: isCompleted ? Colors.black : Colors.blue,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    order['status'] ?? "Unknown",
                    style: GoogleFonts.urbanist(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Get.theme.primaryColor,
                    ),
                  ),
                  Text(
                    "Order ID: ${order['id']}",
                    style: GoogleFonts.urbanist(
                      color: Colors.grey,
                      fontSize: 14,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Route Section
            _buildSectionHeader("Delivery Route"),
            _buildCard(
              context,
              child: Column(
                children: [
                  _buildLocationRow(
                    context,
                    isSource: true,
                    city: order['sender_city'] ?? "N/A",
                    address: order['sender_address'] ?? "N/A",
                    date: order['date'] ?? "N/A",
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 24),
                    child: Container(
                      height: 30,
                      width: 2,
                      color: Colors.grey.withValues(alpha: 0.3),
                    ),
                  ),
                  _buildLocationRow(
                    context,
                    isSource: false,
                    city: order['receiver_city'] ?? "N/A",
                    address: order['receiver_address'] ?? "N/A",
                    date: isCompleted ? "Delivered" : "Expected soon",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Package Details
            _buildSectionHeader("Package Info"),
            _buildCard(
              context,
              child: Column(
                children: [
                  _buildDetailRow(
                    Iconsax.box,
                    "Type",
                    order['package_type'] ?? "N/A",
                  ),
                  const Divider(height: 24),
                  _buildDetailRow(
                    Iconsax.weight,
                    "Weight",
                    "${order['package_weight'] ?? 0} Kg",
                  ),
                  const Divider(height: 24),
                  _buildDetailRow(
                    Iconsax.note,
                    "Description",
                    order['package_description'] ?? "No description",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Payment & Shipping
            _buildSectionHeader("Payment & Shipping"),
            _buildCard(
              context,
              child: Column(
                children: [
                  _buildDetailRow(
                    Iconsax.ship,
                    "Shipping",
                    order['shipping_method'] ?? "N/A",
                  ),
                  const Divider(height: 24),
                  _buildDetailRow(
                    Iconsax.card,
                    "Payment",
                    order['payment_method'] ?? "N/A",
                  ),
                  const Divider(height: 24),
                  _buildDetailRow(
                    Iconsax.moneys,
                    "Total Amount",
                    order['amount'] ?? "N/A",
                    isHighlight: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Action Buttons based on Rules
            // 1. From Me: Receipt (Always? user said "have view e receipt", didn't specify restricted by completion, but standard logic implies always available. Logic: "Orders from me can be tracked only if not completed", "Orders from me have view e receipt".
            if (isFromMe) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () =>
                      Get.toNamed(Routes.RECEIPT, arguments: order),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Get.theme.primaryColor),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    "View E-Receipt",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.bold,
                      color: Get.theme.primaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Track Button Logic
            // From Me: Track only if NOT completed.
            // To Me: Track only if NOT completed.
            if (!isCompleted)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.toNamed(Routes.TRACKING_DETAILS),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Get.theme.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    "Track Order",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.urbanist(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildCard(BuildContext context, {required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.isDarkMode ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildLocationRow(
    BuildContext context, {
    required bool isSource,
    required String city,
    required String address,
    required String date,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              isSource ? Iconsax.box : Iconsax.location,
              color: isSource ? Get.theme.primaryColor : Colors.green,
              size: 20,
            ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    city,
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    date,
                    style: GoogleFonts.urbanist(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                address,
                style: GoogleFonts.urbanist(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value, {
    bool isHighlight = false,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: Get.theme.primaryColor),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.urbanist(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: isHighlight
                ? Get.theme.primaryColor
                : Get.theme.textTheme.bodyMedium?.color,
          ),
        ),
      ],
    );
  }
}
