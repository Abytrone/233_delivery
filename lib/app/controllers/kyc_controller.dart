import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class KYCController extends GetxController {
  final _picker = ImagePicker();

  // Observable variables
  final selectedIdType = 'Ghana Card'.obs;
  final idTypes = ['Ghana Card', 'Passport'];

  // Image paths
  final frontImagePath = ''.obs;
  final backImagePath = ''.obs;

  final isLoading = false.obs;

  void setIdType(String? value) {
    if (value != null) {
      selectedIdType.value = value;
      // Reset images when type changes? Optional.
    }
  }

  Future<void> pickImage(bool isFront) async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        if (isFront) {
          frontImagePath.value = image.path;
        } else {
          backImagePath.value = image.path;
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image: $e');
    }
  }

  Future<void> submitKYC() async {
    if (frontImagePath.isEmpty) {
      Get.snackbar('Error', 'Please upload the front of your ID');
      return;
    }

    // For Ghana Card, usually back is also needed. For Passport, maybe not.
    // Let's enforce back if Ghana Card.
    if (selectedIdType.value == 'Ghana Card' && backImagePath.isEmpty) {
      Get.snackbar('Error', 'Please upload the back of your Ghana Card');
      return;
    }

    isLoading.value = true;

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    isLoading.value = false;
    Get.back(); // Go back to profile
    Get.snackbar('Success', 'KYC Documents submitted for verification');
  }
}
