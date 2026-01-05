class ArticleModel {
  final String title;
  final String description;
  final String imageUrl;
  final String content;

  ArticleModel({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.content,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      content: json['content'] ?? '',
    );
  }
}
