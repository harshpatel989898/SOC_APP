import 'package:get/get.dart';

import 'SplashController.dart';

class Splashbinding  extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put<SplashController>(SplashController());
  }

}

// class LoginBinding  extends Bindings {
//   @override