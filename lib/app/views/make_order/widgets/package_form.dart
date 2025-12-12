import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/widgets/photo_upload_field.dart';

class PackageForm extends StatelessWidget {
  const PackageForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Package Details",
          style: GoogleFonts.urbanist(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Get.theme.textTheme.bodyMedium?.color,
          ),
        ),
        const SizedBox(height: 16),
        _buildLabel("Package Type"),
        const SizedBox(height: 8),
        FormBuilderDropdown<String>(
          name: 'package_type',
          decoration: _inputDecoration(
            context,
            "Select Package Type",
            Iconsax.box,
          ),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
          ]),
          items: const [
            DropdownMenuItem(value: 'Box', child: Text("Box")),
            DropdownMenuItem(value: 'Barrel', child: Text("Barrel")),
            DropdownMenuItem(value: 'Electronics', child: Text("Electronics")),
            DropdownMenuItem(value: 'Documents', child: Text("Documents")),
            DropdownMenuItem(value: 'Other', child: Text("Other")),
          ],
        ),
        const SizedBox(height: 16),
        _buildLabel("Weight (kg)"),
        const SizedBox(height: 8),
        FormBuilderTextField(
          name: 'package_weight',
          decoration: _inputDecoration(context, "Ex: 5.5", Iconsax.weight),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
            FormBuilderValidators.numeric(),
          ]),
        ),
        const SizedBox(height: 16),
        _buildLabel("Dimensions (LxWxH cm) - Optional"),
        const SizedBox(height: 8),
        FormBuilderTextField(
          name: 'package_dimensions',
          decoration: _inputDecoration(context, "Ex: 30x20x15", Iconsax.ruler),
        ),
        const SizedBox(height: 16),
        _buildLabel("Content Description"),
        const SizedBox(height: 8),
        FormBuilderTextField(
          name: 'package_description',
          maxLines: 3,
          decoration: _inputDecoration(
            context,
            "Describe items...",
            Iconsax.note,
          ).copyWith(alignLabelWithHint: true),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
          ]),
        ),
        const SizedBox(height: 16),
        _buildLabel("Package Photo (Optional)"),
        const SizedBox(height: 8),
        const PhotoUploadField(name: 'package_photo'),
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
