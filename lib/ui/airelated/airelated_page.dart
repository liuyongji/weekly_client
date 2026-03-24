import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';

import 'airelated_logic.dart';
import 'airelated_state.dart';

class AiRelatedPage extends StatefulWidget {
  const AiRelatedPage({super.key});

  @override
  State<AiRelatedPage> createState() => _AiRelatedPageState();
}

class _AiRelatedPageState extends State<AiRelatedPage> with AutomaticKeepAliveClientMixin {
  late final AiRelatedLogic logic;
  late final AiRelatedState state;
  final ScrollController _scrollController = ScrollController();
  bool _hasRestoredScroll = false;

  @override
  bool get wantKeepAlive => true; // 【核心】返回 true 开启保活
  
  @override
  void initState() {
    super.initState();
    logic = Get.find<AiRelatedLogic>();
    state = Get.find<AiRelatedLogic>().state;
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

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('无法打开链接：$url')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('AI 相关'),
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
                  itemCount: state.aiItems.length,
                  itemBuilder: (context, index) {
                    return _buildAiItem(state.aiItems[index], index);
                  },
                ),
              );
      }),
    );
  }

  Widget _buildAiItem(AiRelatedBean item, int index) {
    final String itemKey = 'ai_${item.issue}_${index}';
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
                    item.name,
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
                    color: Colors.purple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Text(
                    'Issue ${item.issue}',
                    style: const TextStyle(
                      color: Colors.purple,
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
              item.description,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12.0),
            // 图片（如果有）
            if (item.image.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: CachedNetworkImage(
                  imageUrl: item.image,
                  fit: BoxFit.fitWidth,
                  width: double.infinity,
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
            if (item.link.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _launchUrl(item.link);
                },
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 6.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.purple.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.open_in_new,
                            size: 14,
                            color: Colors.purple,
                          ),
                          const SizedBox(width: 6.0),
                          const Text(
                            '访问链接',
                            style: TextStyle(
                              color: Colors.purple,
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
}
