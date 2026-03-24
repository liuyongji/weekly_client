class ToolBean {
  String name;
  String description;
  String link;
  String image;
  String issue;

  ToolBean({
    required this.name,
    required this.description,
    required this.link,
    required this.image,
    required this.issue,
  });

  factory ToolBean.fromJson(Map<String, dynamic> json) {
    return ToolBean(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      link: json['link'] ?? '',
      image: json['image'] ?? '',
      issue: json['issue'] ?? '',
    );
  }
}
