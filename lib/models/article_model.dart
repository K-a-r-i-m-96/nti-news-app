class ArticleModel {
  final String? articleTitle;
  final String? articleImage;
  final String? articleContent;
  final String? articleAuthor;
  final String articleCategory;

  const ArticleModel({
    required this.articleAuthor,
    required this.articleImage,
    required this.articleTitle,
    required this.articleContent,
    required this.articleCategory,
  });

  factory ArticleModel.fromJson(
    Map<String, dynamic> json, {
    required String category,
  }) {
    return ArticleModel(
      articleContent: json["content"],
      articleImage: json["urlToImage"],
      articleTitle: json["title"],
      articleAuthor: json["author"],
      articleCategory: category,
    );
  }
}
