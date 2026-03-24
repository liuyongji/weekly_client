import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'tools_state.dart';

class ToolsLogic extends GetxController {
  final state = ToolsState();

  @override
  void onReady() {
    super.onReady();
    loadData();
    loadFavorites();
    loadScrollPosition();
  }

  /// 加载工具数据
  Future<void> loadData() async {
    state.isLoading(true);
    try {
      final String response = await rootBundle.loadString('assets/json/tools.json');
      final data = json.decode(response);
      
      // 将数据倒序，从最新的开始显示
      var toolsList = (data as List).map((e) => ToolBean.fromJson(e)).toList();
      toolsList = toolsList.reversed.toList();
      
      state.tools.assignAll(toolsList);
    } catch (e) {
      print('加载工具数据失败：$e');
    } finally {
      state.isLoading(false);
    }
  }

  /// 加载收藏列表
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    state.favorites.assignAll(Set<String>.from(prefs.getStringList('tools_favorites') ?? []));
    print('加载工具收藏数据：${state.favorites.length}');
  }

  /// 切换收藏状态
  Future<void> toggleFavorite(String key) async {
    final prefs = await SharedPreferences.getInstance();
    
    if (state.favorites.contains(key)) {
      state.favorites.remove(key);
      print('取消收藏工具：$key');
    } else {
      state.favorites.add(key);
      print('添加收藏工具：$key');
    }
    
    await prefs.setStringList('tools_favorites', state.favorites.toList());
    print('当前工具收藏：${state.favorites.length}');
  }

  /// 加载滑动位置
  Future<void> loadScrollPosition() async {
    final prefs = await SharedPreferences.getInstance();
    state.savedScrollPosition.value = prefs.getDouble('tools_scroll_position') ?? 0.0;
  }

  /// 保存滑动位置
  Future<void> saveScrollPosition(double position) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('tools_scroll_position', position);
    state.savedScrollPosition.value = position;
  }
}
