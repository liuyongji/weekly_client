import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'airelated_state.dart';

class AiRelatedLogic extends GetxController {
  final state = AiRelatedState();

  @override
  void onReady() {
    super.onReady();
    loadData();
    loadFavorites();
    loadScrollPosition();
  }

  /// 加载AI相关数据
  Future<void> loadData() async {
    state.isLoading(true);
    try {
      final String response = await rootBundle.loadString('assets/json/ai_related.json');
      final data = json.decode(response);
      
      // 将数据倒序，从最新的开始显示
      var aiList = (data as List).map((e) => AiRelatedBean.fromJson(e)).toList();
      aiList = aiList.reversed.toList();
      
      state.aiItems.assignAll(aiList);
    } catch (e) {
      print('加载AI相关数据失败：$e');
    } finally {
      state.isLoading(false);
    }
  }

  /// 加载收藏列表
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    state.favorites.assignAll(Set<String>.from(prefs.getStringList('ai_favorites') ?? []));
    print('加载AI相关收藏数据：${state.favorites.length}');
  }

  /// 切换收藏状态
  Future<void> toggleFavorite(String key) async {
    final prefs = await SharedPreferences.getInstance();
    
    if (state.favorites.contains(key)) {
      state.favorites.remove(key);
      print('取消收藏AI相关：$key');
    } else {
      state.favorites.add(key);
      print('添加收藏AI相关：$key');
    }
    
    await prefs.setStringList('ai_favorites', state.favorites.toList());
    print('当前AI相关收藏：${state.favorites.length}');
  }

  /// 加载滑动位置
  Future<void> loadScrollPosition() async {
    final prefs = await SharedPreferences.getInstance();
    state.savedScrollPosition.value = prefs.getDouble('ai_scroll_position') ?? 0.0;
  }

  /// 保存滑动位置
  Future<void> saveScrollPosition(double position) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('ai_scroll_position', position);
    state.savedScrollPosition.value = position;
  }
}
