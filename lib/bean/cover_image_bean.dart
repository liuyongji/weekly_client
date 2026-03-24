class CoverImageBean {
  String title;
  String path;
  String remotepath;
  String description;
  String issue;

  CoverImageBean({
    required this.title,
    required this.path,
    required this.remotepath,
    this.description='',
    this.issue='',
  });

  factory CoverImageBean.fromJson(Map<String, dynamic> json) {
    return CoverImageBean(
      title: json['title'] ?? json['name'] ?? '',
      path: json['path'] ?? json['image'] ?? '',
      remotepath: json['remotepath'] ?? json['image'] ?? '',
      description: json['description'] ?? '',
      issue: json['issue'] ?? '',
    );
  }
}
