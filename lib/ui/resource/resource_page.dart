import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';

import '../../bean/resource_bean.dart' as bean;
import 'resource_logic.dart';
import 'resource_state.dart';

class ResourcePage extends StatefulWidget {
  const ResourcePage({super.key});

  @override
  State<ResourcePage> createState() => _ResourcePageState();
}

class _ResourcePageState extends State<ResourcePage> with SingleTickerProviderStateMixin,AutomaticKeepAliveClientMixin {
  late final ResourceLogic logic;
  late final ResourceState state;
  final ScrollController _scrollController = ScrollController();
  bool _hasRestoredScroll = false;

  @override
  bool get wantKeepAlive => true; // 【核心】返回 true 开启保活
  
  @override
  void initState() {
    super.initState();
    logic = Get.find<ResourceLogic>();
    state = Get.find<ResourceLogic>().state;
    _scrollController.addListener(_onScrollChanged);
  }

  void _onScrollChanged() {
    logic.saveScrollPosition(_scrollController.offset);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScrollChanged);
    _scrollController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('资源推荐'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Obx(() {
        // 数据加载完成后恢复滑动位置
        if (!state.isLoading.value && !_hasRestoredScroll && state.savedScrollPosition.value > 0) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_scrollController.hasClients && state.savedScrollPosition.value > 0) {
              _scrollController.jumpTo(state.savedScrollPosition.value);
              _hasRestoredScroll = true;
            }
          });
        }
        return state.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: () async => logic.loadData(),
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16.0),
                  itemCount: state.resources.length,
                  itemBuilder: (context, index) {
                    return _buildResourceItem(state.resources[index], index);
                  },
                ),
              );
      }),
    );
  }

  Widget _buildResourceItem(bean.ResourceBean resource, int index) {
    final String itemKey = 'resource_${resource.issue}_${index}';
    final bool isFavorite = state.favorites.contains(itemKey);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: isFavorite ? Colors.green.withOpacity(0.1) : Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题行
            Row(
              children: [
                Expanded(
                  child: Text(
                    resource.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                // Issue 标签
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Text(
                    'Issue ${resource.issue}',
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                // 收藏按钮
                GestureDetector(
                  onTap: () {
                    logic.toggleFavorite(itemKey);
                  },
                  child: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Colors.grey,
                    size: 24,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            // 描述文字
            Text(
              resource.description,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12.0),
            // 图片（如果有）
            if (resource.image.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: CachedNetworkImage(
                  imageUrl: resource.image,
                  fit: BoxFit.fitWidth,
                  width: double.infinity,
                  // height: 150,
                  placeholder: (context, url) => Container(
                    color: Colors.grey[200],
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2.0),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[200],
                    height: 150,
                    child: const Icon(Icons.error_outline, color: Colors.grey),
                  ),
                ),
              ),
            const SizedBox(height: 12.0),
            // 链接按钮
            if (resource.link.isNotEmpty)
              GestureDetector(
                onTap: () async {
                  await _launchUrl(resource.link);
                },
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 6.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.open_in_new,
                            size: 14,
                            color: Colors.blue,
                          ),
                          const SizedBox(width: 6.0),
                          const Text(
                            '访问链接',
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('无法打开链接：$url')),
      );
    }
  }
}
