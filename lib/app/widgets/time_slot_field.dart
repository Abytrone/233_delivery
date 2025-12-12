import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/views/make_order/widgets/time_slot_picker_sheet.dart';

class TimeSlotField extends StatelessWidget {
  final String name;

  const TimeSlotField({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return FormBuilderField<String>(
      name: name,
      validator: (val) =>
          val == null || val.isEmpty ? 'Please schedule a pickup' : null,
      builder: (FormFieldState<String> field) {
        return InkWell(
          onTap: () async {
            final result = await Get.bottomSheet<String>(
              const TimeSlotPickerSheet(),
              isScrollControlled: true,
            );
            if (result != null) {
              field.didChange(result);
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: "Pickup Schedule",
              hintText: "Select Date & Time",
              prefixIcon: const Icon(Iconsax.calendar_1, color: Colors.grey),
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
              suffixIcon: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey,
              ),
            ),
            child: Text(
              field.value ?? '',
              style: field.value == null || field.value!.isEmpty
                  ? TextStyle(color: Colors.grey.shade500)
                  : const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        );
      },
    );
  }
}
