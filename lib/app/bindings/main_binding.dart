import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/main_controller.dart';
import 'package:_233_delivery/app/controllers/home_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
