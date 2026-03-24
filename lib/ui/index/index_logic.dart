import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../bean/cover_image_bean.dart';
import 'index_state.dart';

class IndexLogic extends GetxController {
  final state = IndexState();

  @override
  void onReady() {
    super.onReady();
    loadData();
    loadFavorites();
  }

  /// 加载图片数据
  Future<void> loadData() async {
    state.isLoading(true);
    try {
      // 加载封面图
      final String coverResponse = await rootBundle.loadString('assets/json/cover_images.json');
      final coverData = json.decode(coverResponse);
      state.coverImages.assignAll((coverData as List).map((e) => CoverImageBean.fromJson(e)));
      
      // 加载内页图
      final String innerResponse = await rootBundle.loadString('assets/json/inner_images.json');
      final innerData = json.decode(innerResponse);
      state.innerImages.assignAll((innerData as List).map((e) => CoverImageBean.fromJson(e)));
    } catch (e) {
      print('加载数据失败：$e');
    } finally {
      state.isLoading(false);
    }
  }

  /// 加载收藏列表
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 加载封面图收藏
    state.coverFavorites.assignAll(Set<String>.from(prefs.getStringList('cover_favorites') ?? []));
    
    // 加载内页图收藏
    state.innerFavorites.assignAll(Set<String>.from(prefs.getStringList('inner_favorites') ?? []));
    
    print('加载收藏数据 - 封面图：${state.coverFavorites.length}, 内页图：${state.innerFavorites.length}');
  }

  /// 切换收藏状态
  Future<void> toggleFavorite(String key, int imageIndex, bool isCoverImage) async {
    final prefs = await SharedPreferences.getInstance();
    
    if (isCoverImage) {
      // 操作封面图收藏集合
      if (state.coverFavorites.contains(key)) {
        state.coverFavorites.remove(key);
        print('取消收藏封面图：$key');
      } else {
        state.coverFavorites.add(key);
        print('添加收藏封面图：$key');
      }
      // 持久化封面图收藏
      await prefs.setStringList('cover_favorites', state.coverFavorites.toList());
    } else {
      // 操作内页图收藏集合
      if (state.innerFavorites.contains(key)) {
        state.innerFavorites.remove(key);
        print('取消收藏内页图：$key');
      } else {
        state.innerFavorites.add(key);
        print('添加收藏内页图：$key');
      }
      // 持久化内页图收藏
      await prefs.setStringList('inner_favorites', state.innerFavorites.toList());
    }
    
    print('当前收藏 - 封面图：${state.coverFavorites.length}, 内页图：${state.innerFavorites.length}');
  }

  /// 切换 Tab
  void changeTab(int index) {
    state.currentIndex.value = index;
  }

  /// 设置图片加载状态（本地或远程）
  void setImageUseRemote(int imageIndex, bool useRemote, bool isCoverImage) {
    state.imageUseRemote[imageIndex] = useRemote;
  }
}