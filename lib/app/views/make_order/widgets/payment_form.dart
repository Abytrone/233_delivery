import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class PaymentForm extends StatelessWidget {
  const PaymentForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Shipping Method",
          style: GoogleFonts.urbanist(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Get.theme.textTheme.bodyMedium?.color,
          ),
        ),
        const SizedBox(height: 16),
        FormBuilderRadioGroup<String>(
          name: 'shipping_method',
          decoration: const InputDecoration(border: InputBorder.none),
          initialValue: 'Sea Freight',
          options: [
            _buildShippingOption("Sea Freight", "4-6 Weeks", "\$50 - Economy"),
            _buildShippingOption("Air Freight", "5-10 Days", "\$150 - Express"),
          ],
          controlAffinity: ControlAffinity.trailing,
          activeColor: Get.theme.primaryColor,
        ),

        const Divider(height: 32),

        Text(
          "Payment Method",
          style: GoogleFonts.urbanist(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Get.theme.textTheme.bodyMedium?.color,
          ),
        ),
        const SizedBox(height: 16),

        // Mock Payment Options - Just visual for now or simple selection
        Card(
          elevation: 0,
          color: Get.isDarkMode ? Get.theme.cardColor : Colors.grey[100],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const Icon(Iconsax.card, color: Colors.blue),
            title: Text(
              "Credit/Debit Card",
              style: GoogleFonts.urbanist(fontWeight: FontWeight.w600),
            ),
            trailing: Radio(
              value: true,
              groupValue: true,
              onChanged: (v) {},
              activeColor: Get.theme.primaryColor,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          elevation: 0,
          color: Get.isDarkMode ? Get.theme.cardColor : Colors.grey[100],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const Icon(Iconsax.money, color: Colors.green),
            title: Text(
              "Mobile Money (Ghana)",
              style: GoogleFonts.urbanist(fontWeight: FontWeight.w600),
            ),
            trailing: Radio(
              value: false,
              groupValue: true,
              onChanged: (v) {},
              activeColor: Get.theme.primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  FormBuilderFieldOption<String> _buildShippingOption(
    String title,
    String subtitle,
    String price,
  ) {
    return FormBuilderFieldOption(
      value: title,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Get.isDarkMode ? Get.theme.cardColor : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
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
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.urbanist(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              price,
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.bold,
                color: Get.theme.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
