import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:news_app/models/article_model.dart';

class ArticleService {
  final Dio dio;

  ArticleService({Dio? dio}) : dio = dio ?? Dio();

  Future<List<ArticleModel>> getArticles({required String category}) async {
    Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines',
      queryParameters: {
        'category': category,
        'country': 'us',
        'apiKey':
            dotenv.env['NEWS_API_KEY'] ??
            (throw StateError('NEWS_API_KEY is missing from .env')),
      },
    );

    final Map<String, dynamic> jsonData = response.data;
    final List<dynamic> articles = jsonData['articles'];
    final List<ArticleModel> articlesList = [];
    for (final article in articles) {
      ArticleModel articleModel = ArticleModel.fromJson(
        article as Map<String, dynamic>,
        category: category,
      );
      articlesList.add(articleModel);
    }
    return articlesList;
  }
}
