import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/controllers/my_order_controller.dart';
import 'package:_233_delivery/app/views/my_order/widgets/order_card.dart';
import 'package:_233_delivery/app/widgets/aby_text_field.dart';

import '../../routes/app_pages.dart';

class MyOrderView extends GetView<MyOrderController> {
  const MyOrderView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(
      MyOrderController(),
    ); // Lazy put would be better in binding, but ok for now
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Order',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Iconsax.more_circle)),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 8.0,
            ),
            child: AbyTextField(
              hintText: "Search track ID...",
              prefixIcon: Iconsax.search_normal,
              suffixIcon: Iconsax.scan_barcode,
              onSuffixTap: () async {
                final result = await Get.toNamed(Routes.QR_SCANNER);
                if (result != null) {
                  // Handle scan result - e.g. put in search field
                  Get.snackbar("Scanned", "Result: $result");
                }
              },
            ),
          ),

          // Tab Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: TabBar(
              controller: controller.tabController,
              indicatorWeight: 3,
              tabs: const [
                Tab(text: "From Me"),
                Tab(text: "To Me"),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              children: controller.filters.map((filter) {
                return Obx(() {
                  final isSelected = controller.selectedFilter.value == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: isSelected,
                      onSelected: (selected) => controller.changeFilter(filter),
                      backgroundColor: context.theme.cardColor,
                      selectedColor: Get.theme.primaryColor,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.black : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? Colors.transparent
                              : (context.isDarkMode
                                    ? Colors.grey.shade800
                                    : Colors.grey.shade300),
                        ),
                      ),
                      showCheckmark: false,
                    ),
                  );
                });
              }).toList(),
            ),
          ),

          const SizedBox(height: 16),

          // Order List
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                itemCount: controller.filteredOrders.length,
                itemBuilder: (context, index) {
                  final order = controller.filteredOrders[index];
                  return OrderCard(order: order);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
