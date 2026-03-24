import 'package:get/get.dart';
import '../../bean/cover_image_bean.dart';
import '../../bean/tool_bean.dart';
import '../../bean/ai_related_bean.dart';
import '../../bean/resource_bean.dart';

class AllCollectState {
  // 当前选中的 Tab 索引
  var currentIndex = 0.obs;
  
  // 收藏的封面图列表
  var favoriteCoverImages = <CoverImageBean>[].obs;
  
  // 收藏的内页图列表
  var favoriteInnerImages = <CoverImageBean>[].obs;
  
  // 收藏的工具列表
  var favoriteTools = <ToolBean>[].obs;
  
  // 收藏的 AI 相关列表
  var favoriteAiItems = <AiRelatedBean>[].obs;
  
  // 收藏的资源列表
  var favoriteResources = <ResourceBean>[].obs;
  
  // 加载状态
  var isLoading = true.obs;

  AllCollectState() {
    // Initialize variables
  }
}
