import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/views/article_view.dart';

class MostPopularArticle extends StatelessWidget {
  final ArticleModel article;
  const MostPopularArticle({super.key, required this.article});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 17),
      child: SizedBox(
        width: 232,
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ArticleView(articleModel: article),
              ),
            );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: 240,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(article.articleImage ?? ''),
                    ),
                  ),
                ),
              ),
              Text(
                article.articleTitle ?? 'Untitled article',
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  article.articleCategory,
                  style: TextStyle(color: Color(0xff6D6265), fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
