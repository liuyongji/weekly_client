import 'package:get/get.dart';

class ToolsState {
  // 工具列表
  var tools = <ToolBean>[].obs;
  
  // 加载状态
  var isLoading = true.obs;
  
  // 收藏的工具 key 集合
  var favorites = <String>{}.obs;

  // 滑动位置
  var savedScrollPosition = 0.0.obs;

  ToolsState();
}

class ToolBean {
  String name;
  String link;
  String issue;
  String description;
  String image;

  ToolBean({
    required this.name,
    required this.link,
    required this.issue,
    required this.description,
    required this.image,
  });

  factory ToolBean.fromJson(Map<String, dynamic> json) {
    return ToolBean(
      name: json['name'] ?? '',
      link: json['link'] ?? '',
      issue: json['issue'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
