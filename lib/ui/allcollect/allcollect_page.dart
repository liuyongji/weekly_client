import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../widget/ButtonsTabBarWidget.dart';
import '../../app/routes.dart';
import '../../bean/cover_image_bean.dart';
import 'allcollect_logic.dart';
import 'allcollect_state.dart';


class AllCollectPage extends StatefulWidget {
  @override
  _AllCollectPageState createState() => _AllCollectPageState();
}

class _AllCollectPageState extends State<AllCollectPage> with SingleTickerProviderStateMixin {
  final logic = Get.find<AllCollectLogic>();
  final AllCollectState state = Get.find<AllCollectLogic>().state;
  late PageController _pageConIntloller;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _pageConIntloller = PageController();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _pageConIntloller.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('全部收藏'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // 自定义 TabBar
          Obx(() {
            return ButtonsTabBarWidget(
              [
                Tab(text: '封面图 (${state.favoriteCoverImages.length})'),
                Tab(text: '内页图 (${state.favoriteInnerImages.length})'),
                Tab(text: '工具 (${state.favoriteTools.length})'),
                Tab(text: 'AI 相关 (${state.favoriteAiItems.length})'),
                Tab(text: '资源 (${state.favoriteResources.length})'),
              ],
              (index) {
                logic.changeTab(index);
                _pageConIntloller.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              
              controller: _tabController,
            );
          }),
          // 内容区域
          Expanded(
            child: Obx(() => state.isLoading.value
                ? const Center(child: CircularProgressIndicator())
                : PageView(
                    controller: _pageConIntloller,
                    onPageChanged: (index) {
                      logic.changeTab(index);
                    },
                    children: [
                      _buildCoverImageList(),
                      _buildInnerImageList(),
                      _buildToolList(),
                      _buildAiList(),
                      _buildResourceList(),
                    ],
                  )),
          ),
        ],
      ),
    );
  }

  /// 构建封面图收藏列表
  Widget _buildCoverImageList() {
    return Obx(() {
      if (state.favoriteCoverImages.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                '暂无收藏的封面图',
                style: TextStyle(color: Colors.grey, fontSize: 16.sp),
              ),
            ],
          ),
        );
      }

      return GridView.builder(
        padding: EdgeInsets.all(8.0.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8.0.w,
          crossAxisSpacing: 8.0.w,
          childAspectRatio: 0.75,
        ),
        itemCount: state.favoriteCoverImages.length,
        itemBuilder: (context, index) {
          final image = state.favoriteCoverImages[index];
          return _buildGridItem(image, image.title);
        },
      );
    });
  }

  /// 构建内页图收藏列表
  Widget _buildInnerImageList() {
    return Obx(() {
      if (state.favoriteInnerImages.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                '暂无收藏的内页图',
                style: TextStyle(color: Colors.grey, fontSize: 16.sp),
              ),
            ],
          ),
        );
      }

      return GridView.builder(
        padding: EdgeInsets.all(8.0.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8.0.w,
          crossAxisSpacing: 8.0.w,
          childAspectRatio: 0.75,
        ),
        itemCount: state.favoriteInnerImages.length,
        itemBuilder: (context, index) {
          final image = state.favoriteInnerImages[index];
          return _buildGridItem(image, image.title);
        },
      );
    });
  }

  /// 构建工具收藏列表
  Widget _buildToolList() {
    return Obx(() {
      if (state.favoriteTools.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                '暂无收藏的工具',
                style: TextStyle(color: Colors.grey, fontSize: 16.sp),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: EdgeInsets.all(16.0.w),
        itemCount: state.favoriteTools.length,
        itemBuilder: (context, index) {
          final tool = state.favoriteTools[index];
          return _buildListItem(
            tool.name,
            tool.description,
            tool.image.isNotEmpty ? tool.image : null,
            tool.issue,
          );
        },
      );
    });
  }

  /// 构建 AI 相关收藏列表
  Widget _buildAiList() {
    return Obx(() {
      if (state.favoriteAiItems.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                '暂无收藏的 AI 项目',
                style: TextStyle(color: Colors.grey, fontSize: 16.sp),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: EdgeInsets.all(16.0.w),
        itemCount: state.favoriteAiItems.length,
        itemBuilder: (context, index) {
          final item = state.favoriteAiItems[index];
          return _buildListItem(
            item.name,
            item.description,
            item.image.isNotEmpty ? item.image : null,
            item.issue,
          );
        },
      );
    });
  }

  /// 构建资源收藏列表
  Widget _buildResourceList() {
    return Obx(() {
      if (state.favoriteResources.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                '暂无收藏的资源',
                style: TextStyle(color: Colors.grey, fontSize: 16.sp),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: EdgeInsets.all(16.0.w),
        itemCount: state.favoriteResources.length,
        itemBuilder: (context, index) {
          final resource = state.favoriteResources[index];
          return _buildListItem(
            resource.name,
            resource.description,
            resource.image.isNotEmpty ? resource.image : null,
            resource.issue,
          );
        },
      );
    });
  }

  /// 构建网格项（封面图）
  Widget _buildGridItem(CoverImageBean image, String title) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.imageDetail, arguments: image);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.0.w),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12.0.w)),
                child: Image.network(
                  image.remotepath.isNotEmpty ? image.remotepath : image.path,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: Icon(Icons.broken_image, color: Colors.grey),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0.w),
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建列表项（工具和 AI）
  Widget _buildListItem(String title, String description, String? imagePath, String issue) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.0.w),
      padding: EdgeInsets.all(16.0.w),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.0.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 35.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.w),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.0.w),
                ),
                child: Text(
                  'Issue $issue',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            description,
            style: TextStyle(
              fontSize: 25.sp,
              color: Colors.grey[600],
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          if (imagePath != null) ...[
            SizedBox(height: 12.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0.w),
              child: Image.network(
                imagePath,
                width: double.infinity,
                // height: 150.h,
                fit: BoxFit.fitWidth,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 150.h,
                    color: Colors.grey[200],
                    child: Icon(Icons.broken_image, color: Colors.grey),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
