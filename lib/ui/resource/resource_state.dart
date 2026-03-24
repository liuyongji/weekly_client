import 'package:get/get.dart';
import '../../bean/resource_bean.dart';

class ResourceState {
  // 资源列表
  var resources = <ResourceBean>[].obs;
  
  // 加载状态
  var isLoading = true.obs;
  
  // 收藏的资源 key 集合
  var favorites = <String>{}.obs;

  // 滑动位置
  var savedScrollPosition = 0.0.obs;

  ResourceState() {
    // Initialize variables
  }
}
