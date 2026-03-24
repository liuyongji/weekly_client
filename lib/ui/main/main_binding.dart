
import 'package:get/get.dart';

import 'main_logic.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainLogic());
    // Get.put(IndexLogic());
    // Get.put(DiscoverLogic());
    // Get.put(GallaryLogic());
    // Get.put(UserCenterLogic());
  }
}
