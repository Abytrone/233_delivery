import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/services/theme_service.dart';

class ProfileController extends GetxController {
  final _themeService = ThemeService();
  final isDarkMode = false.obs;
  final name = "Andrew Ainsley".obs;
  final email = "andrew_ainsley@yourdomain.com".obs;
  final image = "assets/images/user.png"; // Using same placeholder

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value =
        _themeService.theme == ThemeMode.dark ||
        (_themeService.theme == ThemeMode.system && Get.isPlatformDarkMode);
  }

  void toggleTheme(bool value) {
    isDarkMode.value = value;
    _themeService.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
