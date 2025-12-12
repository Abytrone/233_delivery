import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';

class SmartAddressField extends StatelessWidget {
  final String name;
  final String label;

  const SmartAddressField({super.key, required this.name, required this.label});

  @override
  Widget build(BuildContext context) {
    return FormBuilderField<String>(
      name: name,
      validator: (val) =>
          val == null || val.isEmpty ? 'This field is required' : null,
      builder: (FormFieldState<String> field) {
        return InkWell(
          onTap: () async {
            // Navigate to Location Picker
            final result = await Get.toNamed(Routes.LOCATION_PICKER);
            if (result != null && result is String) {
              field.didChange(result);
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: label, // Used as label if floating, or hint if not
              hintText: "Tap to select location",
              prefixIcon: const Icon(Iconsax.map_1, color: Colors.grey),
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
              errorText: field.errorText,
              suffixIcon: field.value != null && field.value!.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () => field.didChange(null),
                    )
                  : const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.grey,
                    ),
            ),
            child: Text(
              field.value ?? '',
              style: field.value == null || field.value!.isEmpty
                  ? TextStyle(color: Colors.grey.shade500) // Placeholder style
                  : const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        );
      },
    );
  }
}
