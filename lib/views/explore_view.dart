import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/widgets/explore_articles_list.dart';
import 'package:news_app/widgets/explore_categories_list.dart';
import 'package:news_app/widgets/top_explore_title.dart';

class ExploreView extends StatelessWidget {
  final Future<List<ArticleModel>> future;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const ExploreView({
    super.key,
    required this.onCategorySelected,
    required this.future,
    required this.selectedCategory,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 430,
          height: 127,
          color: Color(0xffe9eefa),
          child: Padding(
            padding: const EdgeInsets.only(
              top: 60,
              bottom: 16,
              left: 32,
              right: 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Explore',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
                ),
                Icon(Icons.search),
              ],
            ),
          ),
        ),
        SizedBox(height: 16),
        ExploreCategoriesList(
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
        ),
        Expanded(
          child: FutureBuilder<List<ArticleModel>>(
            future: future,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Unable to load articles.'));
              }
              final articles = snapshot.data ?? [];
              if (articles.isEmpty) {
                return const Center(child: Text('No articles found.'));
              }
              return CustomScrollView(
                slivers: [
                  TopExploreTitle(articleModel: articles.first),
                  ExploreArticlesList(articles: articles.skip(1).toList()),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
