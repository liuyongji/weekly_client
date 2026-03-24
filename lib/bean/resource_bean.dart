class ResourceBean {
  String name;
  String link;
  String issue;
  String description;
  String image;

  ResourceBean({
    required this.name,
    required this.link,
    required this.issue,
    required this.description,
    required this.image,
  });

  factory ResourceBean.fromJson(Map<String, dynamic> json) {
    return ResourceBean(
      name: json['name'] ?? '',
      link: json['link'] ?? '',
      issue: json['issue'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
