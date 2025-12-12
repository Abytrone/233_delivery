import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/main_controller.dart';
import 'package:_233_delivery/app/views/main/widgets/custom_bottom_nav.dart';
import 'package:_233_delivery/app/views/home/home_view.dart';
import 'package:_233_delivery/app/views/my_order/my_order_view.dart';
import 'package:_233_delivery/app/views/profile/profile_view.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: [
            HomeView(),
            MyOrderView(),
            Center(child: Text("Inbox")),
            ProfileView(),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}
