import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HomeController extends GetxController {
  // Dummy data for Balance
  final balance = 9729.00.obs;

  final trackIdController = TextEditingController();

  // Dummy data for History
  final historyList = [
    {
      "title": "New Order Made!",
      "subtitle": "You have created a new shipping order",
      "time": "2 hours ago",
      "icon": "assets/icons/order.svg", // Placeholder, will need icons
    },
    {
      "title": "Top Up Successful!",
      "subtitle": "You successfully top up your e-wallet for \$600",
      "time": "4 hours ago",
      "icon": "assets/icons/topup.svg",
    },
    {
      "title": "Payment Successful!",
      "subtitle": "Shipping payment of \$40 successfully made",
      "time": "1 day ago",
      "icon": "assets/icons/payment.svg",
    },
    {
      "title": "E-Wallet Connected!",
      "subtitle": "You have connected the e-wallet with Saska",
      "time": "2 days ago",
      "icon": "assets/icons/wallet.svg", // Placeholder
    },
  ];

  @override
  void onClose() {
    trackIdController.dispose();
    super.onClose();
  }
}
