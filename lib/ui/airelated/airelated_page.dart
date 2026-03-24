import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AiRelatedPage extends StatefulWidget {
  const AiRelatedPage({super.key});

  @override
  State<AiRelatedPage> createState() => _AiRelatedPageState();
}

class _AiRelatedPageState extends State<AiRelatedPage> {
  List<AiRelatedBean> aiItems = [];
  bool isLoading = true;
  Set<String> _favorites = {}; // 存储收藏的 item key

  @override
  void initState() {
    super.initState();
    _loadData();
    _loadFavorites();
  }

  Future<void> _loadData() async {
    try {
      final String response = await rootBundle.loadString('assets/json/ai_related.json');
      final data = json.decode(response);
      setState(() {
        // 将数据倒序，从最新的开始显示
        var aiList = (data as List).map((e) => AiRelatedBean.fromJson(e)).toList();
        aiList = aiList.reversed.toList();
        aiItems = aiList;
        isLoading = false;
      });
    } catch (e) {
      print('加载数据失败：$e');
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _favorites = Set<String>.from(prefs.getStringList('ai_favorites') ?? []);
    });
  }

  Future<void> _toggleFavorite(String key) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_favorites.contains(key)) {
        _favorites.remove(key);
      } else {
        _favorites.add(key);
      }
      prefs.setStringList('ai_favorites', _favorites.toList());
    });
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
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: aiItems.length,
                itemBuilder: (context, index) {
                  return _buildAiItem(aiItems[index], index);
                },
              ),
            ),
    );
  }

  Widget _buildAiItem(AiRelatedBean item, int index) {
    final String itemKey = 'ai_${item.issue}_${index}';
    final bool isFavorite = _favorites.contains(itemKey);
    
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
                    _toggleFavorite(itemKey);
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
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 150,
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

class AiRelatedBean {
  String name;
  String link;
  String issue;
  String description;
  String image;

  AiRelatedBean({
    required this.name,
    required this.link,
    required this.issue,
    required this.description,
    required this.image,
  });

  factory AiRelatedBean.fromJson(Map<String, dynamic> json) {
    return AiRelatedBean(
      name: json['name'] ?? '',
      link: json['link'] ?? '',
      issue: json['issue'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
