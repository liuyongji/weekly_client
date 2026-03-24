import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ToolsPage extends StatefulWidget {
  const ToolsPage({super.key});

  @override
  State<ToolsPage> createState() => _ToolsPageState();
}

class _ToolsPageState extends State<ToolsPage> {
  List<ToolBean> tools = [];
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
      final String response = await rootBundle.loadString('assets/json/tools.json');
      final data = json.decode(response);
      setState(() {
        // 将数据倒序，从最新的开始显示
        var toolsList = (data as List).map((e) => ToolBean.fromJson(e)).toList();
        toolsList = toolsList.reversed.toList();
        tools = toolsList;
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
      _favorites = Set<String>.from(prefs.getStringList('tools_favorites') ?? []);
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
      prefs.setStringList('tools_favorites', _favorites.toList());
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
        title: const Text('工具推荐'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: tools.length,
                itemBuilder: (context, index) {
                  return _buildToolItem(tools[index], index);
                },
              ),
            ),
    );
  }

  Widget _buildToolItem(ToolBean tool, int index) {
    final String itemKey = 'tools_${tool.issue}_${index}';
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
                    tool.name,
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
                    'Issue ${tool.issue}',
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
              tool.description,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12.0),
            // 图片（如果有）
            if (tool.image.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: CachedNetworkImage(
                  imageUrl: tool.image,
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
            if (tool.link.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _launchUrl(tool.link);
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
}

class ToolBean {
  String name;
  String link;
  String issue;
  String description;
  String image;

  ToolBean({
    required this.name,
    required this.link,
    required this.issue,
    required this.description,
    required this.image,
  });

  factory ToolBean.fromJson(Map<String, dynamic> json) {
    return ToolBean(
      name: json['name'] ?? '',
      link: json['link'] ?? '',
      issue: json['issue'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
