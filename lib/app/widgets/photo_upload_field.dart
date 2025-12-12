import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';

class PhotoUploadField extends StatelessWidget {
  final String name;

  const PhotoUploadField({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    bool isDark = Get.isDarkMode;
    return FormBuilderField<List<XFile>>(
      name: name,
      builder: (FormFieldState<List<XFile>> field) {
        final hasImage = field.value != null && field.value!.isNotEmpty;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () async {
                final ImagePicker picker = ImagePicker();
                // Pick generic dummy image for now or simulated picker
                final XFile? image = await picker.pickImage(
                  source: ImageSource.gallery,
                );
                if (image != null) {
                  field.didChange([image]);
                }
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  color: isDark ? Get.theme.cardColor : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: field.hasError
                        ? Colors.red
                        : (isDark
                              ? Colors.grey.shade700
                              : Colors.grey.shade300),
                    width: hasImage ? 0 : 1.5,
                    style: BorderStyle.solid,
                  ),
                  image: hasImage
                      ? DecorationImage(
                          image: FileImage(File(field.value!.first.path)),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: hasImage
                    ? Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: IconButton(
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.black54,
                              ),
                              onPressed: () {
                                field.didChange(null);
                              },
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Iconsax.camera,
                            size: 40,
                            color: Get.theme.primaryColor,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Upload Package Photo",
                            style: TextStyle(
                              color: isDark
                                  ? Colors.grey
                                  : Colors.grey.shade600,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "(Optional)",
                            style: TextStyle(
                              color: isDark
                                  ? Colors.grey.shade600
                                  : Colors.grey.shade500,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 8, left: 12),
                child: Text(
                  field.errorText!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
          ],
        );
      },
    );
  }
}
