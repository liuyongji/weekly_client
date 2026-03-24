import 'package:get/get.dart';

import 'allcollect_logic.dart';

class AllCollectBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AllCollectLogic());
  }
}
