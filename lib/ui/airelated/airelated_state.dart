import 'package:get/get.dart';

class AiRelatedState {
  // AI相关列表
  var aiItems = <AiRelatedBean>[].obs;
  
  // 加载状态
  var isLoading = true.obs;
  
  // 收藏的AI相关 key 集合
  var favorites = <String>{}.obs;

  // 滑动位置
  var savedScrollPosition = 0.0.obs;

  AiRelatedState();
}

class AiRelatedBean {
  String name;
  String link;
  String issue;
  String description;
  String image;

  AiRelatedBean({
    required this.name,
    required this.link,
    required this.issue,
    required this.description,
    required this.image,
  });

  factory AiRelatedBean.fromJson(Map<String, dynamic> json) {
    return AiRelatedBean(
      name: json['name'] ?? '',
      link: json['link'] ?? '',
      issue: json['issue'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
