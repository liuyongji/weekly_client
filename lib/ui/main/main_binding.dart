
import 'package:get/get.dart';

import '../index/index_logic.dart';
import '../resource/resource_logic.dart';
import '../tools/tools_logic.dart';
import '../airelated/airelated_logic.dart';
import 'main_logic.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainLogic());
    Get.put(IndexLogic());
    Get.put(ResourceLogic());
    Get.put(ToolsLogic());
    Get.put(AiRelatedLogic());
    // Get.put(GallaryLogic());
    // Get.put(UserCenterLogic());
  }
}
