import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/home_controller.dart';

class TransactionHistory extends GetView<HomeController> {
  const TransactionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Transaction History",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "See All",
                  style: TextStyle(
                    color: Get.theme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.builder(
            physics:
                const NeverScrollableScrollPhysics(), // Scroll managed by parent
            shrinkWrap: true,
            itemCount: controller.historyList.length,
            itemBuilder: (context, index) {
              final item = controller.historyList[index];
              return HistoryItem(
                title: item['title'] as String,
                subtitle: item['subtitle'] as String,
                time: item['time'] as String,
                // Passing a dummy icon data to decide basic styling for now
                isOrder: (item['title'] as String).contains("Order"),
              );
            },
          ),
        ],
      ),
    );
  }
}

class HistoryItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final bool isOrder;

  const HistoryItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isOrder,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        children: [
          Row(
            children: [
              // Icon Box
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: Get.theme.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                // Placeholder Icons
                child: Icon(
                  isOrder ? Icons.edit_document : Icons.download, // Quick logic
                  color: Get.theme.primaryColor,
                ),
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
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Text(
                time,
                style: TextStyle(
                  color: Get.theme.primaryColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
        ],
      ),
    );
  }
}
