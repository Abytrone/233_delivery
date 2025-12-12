import 'package:get/get.dart';
import 'package:_233_delivery/app/views/onboarding/onboarding_view.dart';
import 'package:_233_delivery/app/views/welcome/welcome_view.dart';
import 'package:_233_delivery/app/views/splash/splash_view.dart';
import 'package:_233_delivery/app/views/auth/sign_in/sign_in_view.dart';
import 'package:_233_delivery/app/views/auth/sign_up/sign_up_view.dart';
import 'package:_233_delivery/app/views/main/main_view.dart';
import 'package:_233_delivery/app/views/tracking_details/tracking_details_view.dart';
import 'package:_233_delivery/app/controllers/tracking_controller.dart';
import 'package:_233_delivery/app/views/make_order/make_order_view.dart';
import 'package:_233_delivery/app/controllers/make_order_controller.dart';
import 'package:_233_delivery/app/views/receipt/receipt_view.dart';
import 'package:_233_delivery/app/views/qr_scanner/qr_scanner_view.dart';
import 'package:_233_delivery/app/views/order_details/order_details_view.dart';
import 'package:_233_delivery/app/views/kyc/kyc_verification_view.dart';
import 'package:_233_delivery/app/controllers/kyc_controller.dart';
import 'package:_233_delivery/app/views/location_picker/location_picker_view.dart';
import 'package:_233_delivery/app/views/support/support_view.dart';
import 'package:_233_delivery/app/views/support/restricted_items_view.dart';
import 'package:_233_delivery/app/bindings/main_binding.dart';
part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: Routes.SPLASH, page: () => const SplashView()),
    GetPage(name: Routes.ONBOARDING, page: () => const OnboardingView()),
    GetPage(name: Routes.WELCOME, page: () => const WelcomeView()),
    GetPage(name: Routes.SIGN_IN, page: () => const SignInView()),
    GetPage(name: Routes.SIGN_UP, page: () => const SignUpView()),
    GetPage(
      name: Routes.MAIN,
      page: () => const MainView(),
      binding: MainBinding(),
    ),
    GetPage(
      name: Routes.TRACKING_DETAILS,
      page: () => const TrackingDetailsView(),
      binding: BindingsBuilder(() {
        Get.put(TrackingController());
      }),
    ),
    GetPage(
      name: Routes.MAKE_ORDER,
      page: () => const MakeOrderView(),
      binding: BindingsBuilder(() {
        Get.put(MakeOrderController());
      }),
    ),
    GetPage(name: Routes.RECEIPT, page: () => const ReceiptView()),
    GetPage(name: Routes.QR_SCANNER, page: () => const QRScannerView()),
    GetPage(name: Routes.ORDER_DETAILS, page: () => const OrderDetailsView()),
    GetPage(
      name: Routes.KYC_VERIFICATION,
      page: () => const KYCVerificationView(),
      binding: BindingsBuilder(() {
        Get.put(KYCController());
      }),
    ),
    GetPage(
      name: Routes.LOCATION_PICKER,
      page: () => const LocationPickerView(),
    ),
    GetPage(name: Routes.SUPPORT, page: () => const SupportView()),
    GetPage(
      name: Routes.RESTRICTED_ITEMS,
      page: () => const RestrictedItemsView(),
    ),
  ];
}
