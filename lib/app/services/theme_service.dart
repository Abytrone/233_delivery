import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService {
  final _box = GetStorage();
  final _key = 'themeMode';

  ThemeMode get theme {
    final int? index = _box.read(_key);
    if (index == null) return ThemeMode.system;
    return ThemeMode.values[index];
  }

  void saveThemeMode(ThemeMode mode) => _box.write(_key, mode.index);

  void changeThemeMode(ThemeMode mode) {
    Get.changeThemeMode(mode);
    saveThemeMode(mode);
  }
}
