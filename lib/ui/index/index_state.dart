
import 'package:get/get.dart';
import '../../bean/cover_image_bean.dart';

class IndexState {
  // 当前选中的 Tab 索引
  var currentIndex = 0.obs;
  
  // 封面图列表
  var coverImages = <CoverImageBean>[].obs;
  
  // 内页图列表
  var innerImages = <CoverImageBean>[].obs;
  
  // 加载状态
  var isLoading = true.obs;
  
  // 收藏的图片 key 集合 - 封面图
  var coverFavorites = <String>{}.obs;
  
  // 收藏的图片 key 集合 - 内页图
  var innerFavorites = <String>{}.obs;
  
  // 缓存每个图片的加载状态（本地或远程）
  // key: 'cover_${path}' or 'inner_${path}', value: true=使用远程，false=使用本地
  Map<int, bool> imageUseRemote = {};

  IndexState() {
    // Initialize variables
  }
}
