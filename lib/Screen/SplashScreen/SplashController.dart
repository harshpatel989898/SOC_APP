import 'package:get/get.dart';
import 'package:schepper/utility/RouteInfo.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();

    // Navigate after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed(RouteInfo.loginScreen);
    });
  }
}
