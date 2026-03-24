import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../bean/cover_image_bean.dart';

class IndexPage extends StatefulWidget {
  const IndexPage({super.key});

  @override
  State<IndexPage> createState() => _IndexPageState();
}

class _IndexPageState extends State<IndexPage> {
  List<CoverImageBean> coverImages = [];
  bool isLoading = true;
  // 缓存每个图片的加载状态：true=使用远程，false=使用本地
  Map<int, bool> _imageUseRemote = {};
  // 收藏的图片 key 集合
  Set<String> _favorites = {};

  @override
  void initState() {
    super.initState();
    _loadData();
    _loadFavorites();
  }

  /// 加载收藏列表
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _favorites = Set<String>.from(prefs.getStringList('cover_favorites') ?? []);
    });
  }

  /// 切换收藏状态
  Future<void> _toggleFavorite(String key) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_favorites.contains(key)) {
        _favorites.remove(key);
      } else {
        _favorites.add(key);
      }
      prefs.setStringList('cover_favorites', _favorites.toList());
    });
  }

  Future<void> _loadData() async {
    try {
      final String response = await rootBundle.loadString('assets/json/cover_images.json');
      final data = json.decode(response);
      setState(() {
        coverImages = (data as List).map((e) => CoverImageBean.fromJson(e)).toList();
        isLoading = false;
      });
    } catch (e) {
      print('加载数据失败：$e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('封面图片'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: _buildWaterfallGrid(),
            ),
    );
  }

  Widget _buildWaterfallGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 计算列数，根据屏幕宽度动态调整
        double itemWidth = (constraints.maxWidth - 20) / 2;
        int crossAxisCount = itemWidth < 150 ? 3 : 2;
        
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 10.0,
              crossAxisSpacing: 10.0,
              childAspectRatio: 0.75, // 宽高比，可根据需要调整
            ),
            itemCount: coverImages.length,
            itemBuilder: (context, index) {
              return _buildGridItem(coverImages[index], index);
            },
          ),
        );
      },
    );
  }

  Widget _buildGridItem(CoverImageBean bean, int index) {
    final String itemKey = 'cover_${bean.path}';
    final bool isFavorite = _favorites.contains(itemKey);
    
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.imageDetail, arguments: bean);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8.0,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.0),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildSmartImage(bean, index),
              // 右上角收藏按钮
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () {
                    _toggleFavorite(itemKey);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
              // 底部描述文字
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.7),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        bean.title.isNotEmpty ? bean.title : '封面图片',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 智能图片加载：优先本地，失败后加载远程
  Widget _buildSmartImage(CoverImageBean bean, int index) {
    // 如果已经确定使用远程图片，直接返回
    if (_imageUseRemote[index] == true) {
      return CachedNetworkImage(
        imageUrl: bean.remotepath,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: Colors.grey[200],
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2.0),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          color: Colors.grey[200],
          child: const Icon(Icons.error, color: Colors.grey),
        ),
      );
    }

    // 优先尝试加载本地图片
    return Image.asset(
      'assets/${bean.path}',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        // 本地加载失败，切换到远程图片
        // 使用 postFrameCallback 避免在 build 过程中调用 setState
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _imageUseRemote[index] = true;
            setState(() {});
          }
        });
        
        // 返回一个临时的占位图
        return Container(
          color: Colors.grey[200],
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2.0),
          ),
        );
      },
    );
  }

  

}