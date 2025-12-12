import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/make_order_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:_233_delivery/app/views/make_order/widgets/custom_stepper.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:_233_delivery/app/views/make_order/widgets/sender_form.dart';
import 'package:_233_delivery/app/views/make_order/widgets/receiver_form.dart';
import 'package:_233_delivery/app/views/make_order/widgets/package_form.dart';
import 'package:_233_delivery/app/views/make_order/widgets/payment_form.dart';
import 'package:_233_delivery/app/views/make_order/widgets/finish_step.dart';

class MakeOrderView extends GetView<MakeOrderController> {
  const MakeOrderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Make Order",
          style: GoogleFonts.urbanist(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Custom Stepper will go here
          Obx(() => _buildStepper(context)),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Obx(() => _buildStepContent(context)),
            ),
          ),

          // Bottom Button
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.nextStep,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Get.theme.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Obx(
                  () => Text(
                    controller.currentStep == controller.steps.length - 1
                        ? "Submit Order"
                        : "Continue",
                    style: GoogleFonts.urbanist(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepper(BuildContext context) {
    return CustomStepper(
      steps: controller.steps,
      currentStep: controller.currentStep,
      onStepTapped: controller.jumpToStep,
    );
  }

  Widget _buildStepContent(BuildContext context) {
    return FormBuilder(
      key: controller.formKey,
      initialValue: controller.formData,
      child: contentSwitch(),
    );
  }

  Widget contentSwitch() {
    switch (controller.currentStep) {
      case 0:
        return const SenderForm();
      case 1:
        return const ReceiverForm();
      case 2:
        return const PackageForm();
      case 3:
        return const PaymentForm();
      case 4:
        return const FinishStep();
      default:
        return const SizedBox.shrink();
    }
  }
}
