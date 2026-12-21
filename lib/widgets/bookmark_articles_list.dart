// import 'package:flutter/material.dart';
// import 'package:news_app/models/article_model.dart';
// import 'package:news_app/widgets/explore_article.dart';

// class BookmarkArticlesList extends StatelessWidget {
//   List<ArticleModel> articles;
//   BookmarkArticlesList({required this.articles});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Padding(
//         padding: const EdgeInsets.only(right: 32, left: 32),
//         child: ListView.separated(
//           itemBuilder: (context, index) =>
//               ExploreArticle(article: articles[index]),
//           separatorBuilder: (context, index) => SizedBox(height: 24),
//           itemCount: articles.length,
//         ),
//       ),
//     );
//   }
// }
