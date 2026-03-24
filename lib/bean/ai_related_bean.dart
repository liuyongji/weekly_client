class AiRelatedBean {
  String name;
  String description;
  String link;
  String issue;
  String image;

  AiRelatedBean({
    required this.name,
    required this.description,
    required this.link,
    required this.issue,
    required this.image,
  });

  factory AiRelatedBean.fromJson(Map<String, dynamic> json) {
    return AiRelatedBean(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      link: json['link'] ?? '',
      issue: json['issue'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
