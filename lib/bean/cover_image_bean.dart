class CoverImageBean {
  String title;
  String path;
  String remotepath;
  String description;

  CoverImageBean({
    required this.title,
    required this.path,
    required this.remotepath,
    this.description='',
  });

  factory CoverImageBean.fromJson(Map<String, dynamic> json) {
    return CoverImageBean(
      title: json['title'] ?? '',
      path: json['path'] ?? '',
      remotepath: json['remotepath'] ?? '',
      description: json['description'] ?? '',
    );
  }
}
