import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../bean/cover_image_bean.dart';
import '../../bean/tool_bean.dart';
import '../../bean/ai_related_bean.dart';
import '../../bean/resource_bean.dart';
import 'allcollect_state.dart';

class AllCollectLogic extends GetxController {
  final state = AllCollectState();

  @override
  void onReady() {
    super.onReady();
    _loadFavorites();
  }

  /// 加载所有收藏的数据
  Future<void> _loadFavorites() async {
    state.isLoading(true);

    try {
      final prefs = await SharedPreferences.getInstance();
      
      // 1. 加载封面图收藏
      await _loadFavoriteCoverImages(prefs);
      
      // 2. 加载内页图收藏
      await _loadFavoriteInnerImages(prefs);
      
      // 3. 加载工具收藏
      await _loadFavoriteTools(prefs);
      
      // 4. 加载 AI 相关收藏
      await _loadFavoriteAiItems(prefs);
      
      // 5. 加载资源收藏
      await _loadFavoriteResources(prefs);
    } catch (e) {
      print('加载收藏数据失败：$e');
    } finally {
      state.isLoading(false);
    }
  }

  /// 加载收藏的封面图
  Future<void> _loadFavoriteCoverImages(SharedPreferences prefs) async {
    final favoriteKeys = prefs.getStringList('cover_favorites') ?? [];
    if (favoriteKeys.isEmpty) {
      return;
    }

    // 读取 cover_images.json
    final String jsonString = await rootBundle.loadString('assets/json/cover_images.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    final List<CoverImageBean> allCoverImages = jsonList.map((json) => CoverImageBean.fromJson(json)).toList();

    // 根据 key 筛选出收藏的图片
    List<CoverImageBean> favorites = [];
    for (int i = 0; i < allCoverImages.length; i++) {
      String key = 'cover_${allCoverImages[i].path}';
      if (favoriteKeys.contains(key)) {
        favorites.add(allCoverImages[i]);
      }
    }
    state.favoriteCoverImages(favorites);
  }

  /// 加载收藏的内页图
  Future<void> _loadFavoriteInnerImages(SharedPreferences prefs) async {
    final favoriteKeys = prefs.getStringList('inner_favorites') ?? [];
    if (favoriteKeys.isEmpty) {
      return;
    }

    // 读取 inner_images.json
    final String jsonString = await rootBundle.loadString('assets/json/inner_images.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    final List<CoverImageBean> allInnerImages = jsonList.map((json) => CoverImageBean.fromJson(json)).toList();

    // 根据 key 筛选出收藏的图片
    List<CoverImageBean> favorites = [];
    for (int i = 0; i < allInnerImages.length; i++) {
      String key = 'inner_${allInnerImages[i].path}';
      if (favoriteKeys.contains(key)) {
        favorites.add(allInnerImages[i]);
      }
    }
    state.favoriteInnerImages(favorites);
  }

  /// 加载收藏的工具
  Future<void> _loadFavoriteTools(SharedPreferences prefs) async {
    final favoriteKeys = prefs.getStringList('tools_favorites') ?? [];
    if (favoriteKeys.isEmpty) {
      return;
    }

    // 读取 tools.json
    final String jsonString = await rootBundle.loadString('assets/json/tools.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    // 需要与 tools_page.dart 保持一致：倒序加载
    final List<ToolBean> allTools = jsonList.map((json) => ToolBean.fromJson(json)).toList().reversed.toList();

    // 根据 key 筛选出收藏的工具
    List<ToolBean> favorites = [];
    for (int i = 0; i < allTools.length; i++) {
      String key = 'tools_${allTools[i].issue}_$i';
      if (favoriteKeys.contains(key)) {
        favorites.add(allTools[i]);
      }
    }
    print('收藏的工具：${favorites.length}');
    state.favoriteTools(favorites);
  }

  /// 加载收藏的 AI 相关项目
  Future<void> _loadFavoriteAiItems(SharedPreferences prefs) async {
    final favoriteKeys = prefs.getStringList('ai_favorites') ?? [];
    if (favoriteKeys.isEmpty) {
      return;
    }

    // 读取 ai_related.json
    final String jsonString = await rootBundle.loadString('assets/json/ai_related.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    // 需要与 airelated_page.dart 保持一致：倒序加载
    final List<AiRelatedBean> allAiItems = jsonList.map((json) => AiRelatedBean.fromJson(json)).toList().reversed.toList();

    // 根据 key 筛选出收藏的 AI 项目
    List<AiRelatedBean> favorites = [];
    for (int i = 0; i < allAiItems.length; i++) {
      String key = 'ai_${allAiItems[i].issue}_$i';
      if (favoriteKeys.contains(key)) {
        favorites.add(allAiItems[i]);
      }
    }
    print('收藏的 AI 项目：${favorites.length}');
    state.favoriteAiItems(favorites);
  }

  /// 加载收藏的资源
  Future<void> _loadFavoriteResources(SharedPreferences prefs) async {
    final favoriteKeys = prefs.getStringList('resource_favorites') ?? [];
    if (favoriteKeys.isEmpty) {
      return;
    }

    // 读取 resource.json
    final String jsonString = await rootBundle.loadString('assets/json/resource.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    // 需要与 resource_page.dart 保持一致：倒序加载
    final List<ResourceBean> allResources = jsonList.map((json) => ResourceBean.fromJson(json)).toList().reversed.toList();

    // 根据 key 筛选出收藏的资源
    List<ResourceBean> favorites = [];
    for (int i = 0; i < allResources.length; i++) {
      String key = 'resource_${allResources[i].issue}_$i';
      if (favoriteKeys.contains(key)) {
        favorites.add(allResources[i]);
      }
    }
    print('收藏的资源：${favorites.length}');
    state.favoriteResources(favorites);
  }

  /// 切换 Tab
  void changeTab(int index) {
    state.currentIndex(index);
  }

  @override
  void onClose() {
    super.onClose();
  }
}
