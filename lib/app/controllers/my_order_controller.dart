import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrderController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  final selectedFilter = "All".obs;

  final filters = ["All", "Pending", "On Process", "Delivered"];

  final orders = [
    {
      "id": "SK92863628",
      "status": "On Process",
      "from": "Jakarta",
      "to": "Bandung",
      "status_detail": "On transit area",
      "icon": "truck",
    },
    {
      "id": "SK83637729",
      "status": "Completed", // Mapped to Delivered for filter
      "from": "Surabaya",
      "to": "Malang",
      "status_detail": "Package received",
      "icon": "box",
    },
    {
      "id": "SK92746287",
      "status": "Completed",
      "from": "Medan",
      "to": "Aceh",
      "status_detail": "Package received",
      "icon": "truck",
    },
    {
      "id": "SK28374628",
      "status": "Pending",
      "from": "Bali",
      "to": "Lombok",
      "status_detail": "Waiting for courier",
      "icon": "box",
    },
  ].obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      update(); // Trigger rebuild or variable update if needed
      // Since filteredOrders is a getter calculated on fly, we just need UI to rebuild.
      // But filteredOrders isn't an observable itself, so we might need to wrap the ListView in GetBuilder or make filteredOrders an RxList.
      // Easiest: make source lists observable or force update.
      filteredOrders; // Accessing checks state
      selectedFilter
          .refresh(); // Hack to trigger Obx if it depends on selectedFilter, but better to use GetBuilder for TabView or just set state.
    });
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  void changeFilter(String filter) {
    selectedFilter.value = filter;
  }

  List<Map<String, String>> get filteredOrders {
    // 1. Select the source list based on tab
    List<Map<String, String>> sourceList = tabController.index == 0
        ? fromMeOrders
        : toMeOrders;

    // 2. Filter by status chip
    if (selectedFilter.value == "All") {
      return sourceList;
    }

    // Map filter names to status values if needed
    String statusToFind = selectedFilter.value;
    if (statusToFind == "Delivered") statusToFind = "Completed";

    return sourceList
        .where((order) => order['status'] == statusToFind)
        .toList();
  }

  // Mock Data separated
  final fromMeOrders = [
    {
      "id": "SK27367279",
      "status": "On Process",
      "status_detail": "On transit area",
      "icon": "box",
      "date": "Dec 10, 2024",
      "amount": "\$50.00",
      "sender_name": "Aby",
      "sender_phone": "+233 54 123 4567",
      "sender_city": "Accra",
      "sender_address": "123 Main St, Accra",
      "receiver_name": "John Doe",
      "receiver_phone": "+1 987 654 3210",
      "receiver_city": "New York",
      "receiver_address": "456 Broadway, NY",
      "package_type": "Box",
      "package_weight": "5.5",
      "package_description": "Electronics and documents",
      "shipping_method": "Sea Freight",
      "payment_method": "Mobile Money",
      "is_from_me": "true",
    },
    {
      "id": "SK38379295",
      "status": "Completed",
      "status_detail": "Package received",
      "icon": "truck",
    },
    {
      "id": "SK73869173",
      "status": "Completed",
      "status_detail": "Package received",
      "icon": "truck",
      "date": "Nov 28, 2024",
      "amount": "\$150.00",
      "sender_name": "Aby",
      "sender_phone": "+233 54 123 4567",
      "sender_city": "Kumasi",
      "sender_address": "Kejetia Market",
      "receiver_name": "Jane Smith",
      "receiver_phone": "+44 20 7946 0958",
      "receiver_city": "London",
      "receiver_address": "10 Downing St",
      "package_type": "Barrrel",
      "package_weight": "25.0",
      "package_description": "Personal effects",
      "shipping_method": "Air Freight",
      "payment_method": "Credit Card",
      "is_from_me": "true",
    },
  ];

  final toMeOrders = [
    {
      "id": "RCV99887766",
      "status": "Pending",
      "status_detail": "Waiting for courier",
      "icon": "box",
      "date": "Dec 12, 2024",
      "amount": "\$30.00",
      "sender_name": "Michael Scott",
      "sender_phone": "+1 555 123 4567",
      "sender_city": "Scranton",
      "sender_address": "Paper Company",
      "receiver_name": "Aby",
      "receiver_phone": "+233 54 123 4567",
      "receiver_city": "Accra",
      "receiver_address": "East Legon",
      "package_type": "Documents",
      "package_weight": "0.5",
      "package_description": "Legal contracts",
      "shipping_method": "Express",
      "payment_method": "Sender Paid",
      "is_from_me": "false",
    },
    {
      "id": "RCV55443322",
      "status": "Completed",
      "status_detail": "Delivered to reception",
      "icon": "truck",
      "date": "Oct 15, 2024",
      "amount": "\$120.00",
      "sender_name": "Amazon",
      "sender_phone": "+1 888 280 4331",
      "sender_city": "Seattle",
      "sender_address": "Fulfillment Center",
      "receiver_name": "Aby",
      "receiver_phone": "+233 54 123 4567",
      "receiver_city": "Accra",
      "receiver_address": "East Legon",
      "package_type": "Electronics",
      "package_weight": "2.0",
      "package_description": "Laptop",
      "shipping_method": "DHL Express",
      "payment_method": "Credit Card",
      "is_from_me": "false",
    },
  ];
}
