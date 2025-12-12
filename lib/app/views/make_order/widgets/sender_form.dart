import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/widgets/smart_address_field.dart';
import 'package:_233_delivery/app/widgets/time_slot_field.dart';

class SenderForm extends StatelessWidget {
  const SenderForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Sender Details",
          style: GoogleFonts.urbanist(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Get.theme.textTheme.bodyMedium?.color,
          ),
        ),
        const SizedBox(height: 16),
        _buildLabel("Sender Name"),
        const SizedBox(height: 8),
        FormBuilderTextField(
          name: 'sender_name',
          decoration: _inputDecoration(context, "Sender Name", Iconsax.user),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
          ]),
        ),
        const SizedBox(height: 16),
        _buildLabel("Phone Number"),
        const SizedBox(height: 8),
        FormBuilderTextField(
          name: 'sender_phone',
          decoration: _inputDecoration(context, "Phone Number", Iconsax.call),
          keyboardType: TextInputType.phone,
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
            FormBuilderValidators.numeric(),
          ]),
        ),
        const SizedBox(height: 16),
        _buildLabel("Email"),
        const SizedBox(height: 8),
        FormBuilderTextField(
          name: 'sender_email',
          decoration: _inputDecoration(context, "Email", Iconsax.sms),
          keyboardType: TextInputType.emailAddress,
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
            FormBuilderValidators.email(),
          ]),
        ),
        const SizedBox(height: 16),
        _buildLabel("City / Province"),
        const SizedBox(height: 8),
        FormBuilderTextField(
          name: 'sender_city',
          decoration: _inputDecoration(
            context,
            "City / Province",
            Iconsax.location,
          ),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
          ]),
        ),
        const SizedBox(height: 16),
        _buildLabel("Sender Address"),
        const SizedBox(height: 8),
        const SmartAddressField(
          name: 'sender_address',
          label: "Address Details",
        ),
        const SizedBox(height: 16),
        _buildLabel("Pickup Schedule"),
        const SizedBox(height: 8),
        const TimeSlotField(name: 'pickup_schedule'),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.urbanist(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Get.isDarkMode ? Colors.white70 : Colors.black87,
      ),
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context,
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.grey),
      filled: true,
      fillColor: Get.isDarkMode
          ? Get.theme.cardColor
          : Get.theme.inputDecorationTheme.fillColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Get.theme.primaryColor),
      ),
    );
  }
}
