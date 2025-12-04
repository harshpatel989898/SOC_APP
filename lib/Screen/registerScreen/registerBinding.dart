import 'package:get/get.dart';
import 'RegisterController.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(() => RegisterController());
    // or use Get.put if you don’t want lazy loading:
    // Get.put(RegisterController());
  }
}
