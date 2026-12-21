import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/widgets/explore_article.dart';

class ExploreArticlesList extends StatelessWidget {
  final List<ArticleModel> articles;
  const ExploreArticlesList({super.key, required this.articles});
  @override
  Widget build(BuildContext context) {
    return SliverPadding(
          padding: const EdgeInsets.only(right: 32, left: 32, top: 26),
          sliver: SliverList.separated(
            itemBuilder: (context, index) =>
                ExploreArticle(article: articles[index]),
            separatorBuilder: (context, index) => SizedBox(height: 24),
            itemCount: articles.length,
          ),
        );
  }
}
