import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrackingStep extends StatelessWidget {
  final String title;
  final String date;
  final String status; // 'completed', 'pending'
  final bool isLast;
  final bool isFirst;

  const TrackingStep({
    super.key,
    required this.title,
    required this.date,
    required this.status,
    this.isLast = false,
    this.isFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    final isCompleted = status == 'completed';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            // Dot
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted
                      ? Get.theme.primaryColor
                      : Colors.grey.shade300,
                  width: isCompleted ? 6 : 2,
                ),
                color: context.theme.scaffoldBackgroundColor,
              ),
              child: isCompleted
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Get.theme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : (isFirst)
                  ? // Current waiting step styled differently if needed
                    Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
            // Line
            if (!isLast)
              Container(
                width: 2,
                height:
                    50, // Fixed height for step, or use IntrinsicHeight on Row
                color: Colors.grey.shade300,
                margin: const EdgeInsets.symmetric(vertical: 4),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
              const SizedBox(height: 24), // Spacing for next item
            ],
          ),
        ),
      ],
    );
  }
}
