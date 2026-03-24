import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../bean/cover_image_bean.dart';
import 'index_logic.dart';

class IndexPage extends StatefulWidget {
  const IndexPage({super.key});

  @override
  State<IndexPage> createState() => _IndexPageState();
}

class _IndexPageState extends State<IndexPage> with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late PageController _pageController;
  late TabController _tabController;
  final logic = Get.find<IndexLogic>();
  final state = Get.find<IndexLogic>().state;
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _tabController.dispose();
    logic.onClose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('首页'),
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 50.0, // 限制标题栏高度
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Obx(() => Tab(text: '封面图 (${state.coverImages.length})')),
            Obx(() => Tab(text: '内页图 (${state.innerImages.length})')),
          ],
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.black,
          onTap: (index) {
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
        ),
      ),
      body: Obx(() => state.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : PageView(
              controller: _pageController,
              onPageChanged: (index) {
                logic.changeTab(index);
                _tabController.animateTo(index);
              },
              children: [
                _buildWaterfallGrid(state.coverImages, true),
                _buildWaterfallGrid(state.innerImages, false),
              ],
            )),
    );
  }

  Widget _buildWaterfallGrid(List<CoverImageBean> images, bool isCoverImage) {
    return RefreshIndicator(
      onRefresh: () async => logic.loadData(),
      child: LayoutBuilder(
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
              itemCount: images.length,
              itemBuilder: (context, index) {
                return _buildGridItem(images[index], index, isCoverImage);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridItem(CoverImageBean bean, int index, bool isCoverImage) {
    // 根据类型生成不同的 key（使用 path 而不是 remotepath）
    final String prefix = isCoverImage ? 'cover' : 'inner';
    final String itemKey = '${prefix}_${bean.path}';
    // 判断是否已收藏
    final bool isFavorite = isCoverImage 
        ? state.coverFavorites.contains(itemKey)
        : state.innerFavorites.contains(itemKey);
    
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
                child: Obx(() {
                  final String prefix = isCoverImage ? 'cover' : 'inner';
                  final String itemKey = '${prefix}_${bean.path}';
                  // 判断是否已收藏
                  final bool isFavorite = isCoverImage 
                      ? state.coverFavorites.contains(itemKey)
                      : state.innerFavorites.contains(itemKey);
                  
                  return GestureDetector(
                    onTap: () {
                      logic.toggleFavorite(itemKey, index, isCoverImage);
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
                  );
                }),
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
                        bean.title.isNotEmpty ? bean.title :bean.issue,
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

    return CachedNetworkImage(
      imageUrl: bean.remotepath,
      fit: BoxFit.cover,
      placeholder:
          (context, url) => Container(
            color: Colors.grey[200],
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2.0),
            ),
          ),
      errorWidget:
          (context, url, error) => Container(
            color: Colors.grey[200],
            child: const Icon(Icons.error, color: Colors.grey),
          ),
    );
  }

  

}