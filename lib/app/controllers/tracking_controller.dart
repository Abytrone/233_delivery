import 'package:get/get.dart';

class TrackingController extends GetxController {
  final orderId = "SK27367279".obs;

  // Driver Info
  final driverName = "Marvin McKinney".obs;
  final driverRating = 4.8.obs;
  final driverImage = "assets/images/user.png";

  // Package Stats
  final estimateTime = "2-3 days".obs;
  final packageWeight = "2.4 kg".obs;

  // Timeline Data
  final trackingSteps = [
    {
      "title": "922 Messerschmidt Circle DC",
      "date": "December 22, 2024 | 09:41 AM",
      "status": "completed",
    },
    {
      "title": "9081 Lakewood Gardens Junction DC",
      "date": "December 22, 2024 | 09:44 AM",
      "status": "completed",
    },
    {
      "title": "800 Sunnyside Crossing DC",
      "date": "Waiting",
      "status": "pending",
    },
    {
      "title": "21833 Clyde Gallagher Parkway DC",
      "date": "Waiting",
      "status": "pending",
    },
    {
      "title": "39062 Butternut Pass",
      "date": "Waiting",
      "status": "pending", // destination
    },
  ].obs;
}
