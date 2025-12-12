import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/main_controller.dart';
import 'package:iconsax/iconsax.dart';

class CustomBottomNav extends GetView<MainController> {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BottomNavigationBar(
        currentIndex: controller.selectedIndex.value,
        onTap: controller.changeIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Get.theme.primaryColor,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        backgroundColor: context.isDarkMode
            ? const Color(0xFF1F222A)
            : Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Iconsax.home),
            label: "Home",
            activeIcon: Icon(Iconsax.home_25),
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.document_text),
            label: "My Order",
            activeIcon: Icon(Iconsax.document_text_15),
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.message_text),
            label: "Inbox",
            activeIcon: Icon(Iconsax.message_text_15),
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.profile_circle),
            label: "Profile",
            activeIcon: Icon(Iconsax.profile_circle5),
          ),
        ],
      ),
    );
  }
}
