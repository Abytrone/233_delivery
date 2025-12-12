import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

class MakeOrderController extends GetxController {
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

  // Observable step index
  final _currentStep = 0.obs;
  int get currentStep => _currentStep.value;

  // Step titles
  final steps = ["Sender", "Receiver", "Package", "Payment", "Finish"];

  // Track the highest step reached to allow jumping back and forth within valid range
  final _highestStepReached = 0.obs;

  // Store form data to persist values when switching steps
  final Map<String, dynamic> formData = {};

  void nextStep() {
    if (_currentStep.value < steps.length - 1) {
      // Validate current step fields
      if (formKey.currentState?.saveAndValidate() ?? false) {
        // Save current values to formData
        formData.addAll(formKey.currentState?.value ?? {});

        // Move to next step
        _currentStep.value++;

        // Update highest reached if we moved forward into new territory
        if (_currentStep.value > _highestStepReached.value) {
          _highestStepReached.value = _currentStep.value;
        }
      }
    } else {
      // Finish logic
      // Save final fields if any (though usually Finish step is just review)
      formData.addAll(formKey.currentState?.value ?? {});
      Get.back();
      Get.snackbar("Success", "Order placed successfully!");
    }
  }

  void previousStep() {
    if (_currentStep.value > 0) {
      // Save current values before going back, just in case (optional, but good UX)
      formKey.currentState?.save();
      formData.addAll(formKey.currentState?.value ?? {});

      _currentStep.value--;
    }
  }

  void jumpToStep(int step) {
    // Only allow jumping if:
    // 1. It's a previous step OR
    // 2. It's the "next" step (implies current is valid? No, usually explicitly clicking next validates)
    // 3. We have already reached that step before (highestStepReached)

    // Logic: Allow jumping anywhere <= highestStepReached
    if (step <= _highestStepReached.value) {
      // Save current valid or invalid state just to keep input
      formKey.currentState?.save();
      formData.addAll(formKey.currentState?.value ?? {});

      // Note: If jumping strictly forward beyond current+1, we might skip validation of intermediate steps if logic is loose.
      // But here we constrain to _highestStepReached, which implies we passed validation previously.
      _currentStep.value = step;
    } else if (step == _currentStep.value + 1) {
      // If user tries to click the exact next step, treat it like "Next" button
      nextStep();
    }
  }
}
