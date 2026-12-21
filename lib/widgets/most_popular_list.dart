import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/widgets/most_popular_article.dart';

class MostPopularList extends StatelessWidget {
  final Future<List<ArticleModel>> future;
  const MostPopularList({super.key, required this.future});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 13),
      child: SizedBox(
        height: 270,
        child: FutureBuilder<List<ArticleModel>>(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return const Center(child: Text('Unable to load articles.'));
            }
            final articles = snapshot.data ?? [];
            return ListView.builder(
              itemCount: articles.length,
              padding: EdgeInsets.only(left: 32),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) =>
                  MostPopularArticle(article: articles[index],),
            );
          },
        ),
      ),
    );
  }
}
