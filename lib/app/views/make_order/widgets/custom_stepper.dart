import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomStepper extends StatelessWidget {
  final List<String> steps;
  final int currentStep;

  final Function(int)? onStepTapped;

  const CustomStepper({
    super.key,
    required this.steps,
    required this.currentStep,
    this.onStepTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Row(
        children: steps.asMap().entries.map((entry) {
          int index = entry.key;
          String title = entry.value;
          bool isActive = index <= currentStep;
          bool isCompleted = index < currentStep;
          bool isLast = index == steps.length - 1;

          return Expanded(
            child: Row(
              children: [
                // Step Circle
                GestureDetector(
                  onTap: () => onStepTapped?.call(index),
                  child: Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: isActive
                              ? Get.theme.primaryColor
                              : Get.isDarkMode
                              ? Colors.grey[800]
                              : Colors.grey[300],
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isActive ? Colors.transparent : Colors.grey,
                            width: 0,
                          ),
                        ),
                        child: Center(
                          child: isCompleted
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.black,
                                  size: 20,
                                )
                              : Text(
                                  "${index + 1}",
                                  style: GoogleFonts.urbanist(
                                    color: isActive
                                        ? Colors.black
                                        : Colors.grey,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        title,
                        style: GoogleFonts.urbanist(
                          fontSize: 12,
                          color: isActive
                              ? Get.theme.primaryColor
                              : Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                // Connector Line
                if (!isLast)
                  Expanded(
                    child: Container(
                      height:
                          1, // Dashed line simulation by simplistic line for now
                      margin: const EdgeInsets.only(
                        bottom: 20,
                        left: 4,
                        right: 4,
                      ),
                      color: isCompleted
                          ? Get.theme.primaryColor
                          : Colors.grey[400],
                    ),
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
