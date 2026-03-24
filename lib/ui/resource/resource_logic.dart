import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../bean/resource_bean.dart';
import 'resource_state.dart';

class ResourceLogic extends GetxController {
  final state = ResourceState();

  @override
  void onReady() {
    super.onReady();
    loadData();
    loadFavorites();
    loadScrollPosition();
  }

  /// 加载资源数据
  Future<void> loadData() async {
    state.isLoading(true);
    try {
      final String response = await rootBundle.loadString('assets/json/resource.json');
      final data = json.decode(response);
      
      // 将数据倒序，从最新的开始显示
      var resourcesList = (data as List).map((e) => ResourceBean.fromJson(e)).toList();
      resourcesList = resourcesList.reversed.toList();
      
      state.resources.assignAll(resourcesList);
    } catch (e) {
      print('加载资源数据失败：$e');
    } finally {
      state.isLoading(false);
    }
  }

  /// 加载收藏列表
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    state.favorites.assignAll(Set<String>.from(prefs.getStringList('resource_favorites') ?? []));
    print('加载资源收藏数据：${state.favorites.length}');
  }

  /// 切换收藏状态
  Future<void> toggleFavorite(String key) async {
    final prefs = await SharedPreferences.getInstance();
    
    if (state.favorites.contains(key)) {
      state.favorites.remove(key);
      print('取消收藏资源：$key');
    } else {
      state.favorites.add(key);
      print('添加收藏资源：$key');
    }
    
    await prefs.setStringList('resource_favorites', state.favorites.toList());
    print('当前资源收藏：${state.favorites.length}');
  }

  /// 加载滑动位置
  Future<void> loadScrollPosition() async {
    final prefs = await SharedPreferences.getInstance();
    state.savedScrollPosition.value = prefs.getDouble('resource_scroll_position') ?? 0.0;
  }

  /// 保存滑动位置
  Future<void> saveScrollPosition(double position) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('resource_scroll_position', position);
    state.savedScrollPosition.value = position;
  }
}
