import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class ExploreArticle extends StatelessWidget {
  final ArticleModel article;
  const ExploreArticle({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 366,
      height: 80,
      child: Row(
        children: [
          SizedBox(
            width: 190,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  article.articleTitle ?? 'Untitled article',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
                Row(
                  children: [
                    Image.asset('assets/image/article_writer.png'),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(
                        'Harry Harper · Apr 12, 2023',
                        style: TextStyle(
                          color: Color(0xff6D6265),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          if (article.articleImage != null && article.articleImage != '')
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                article.articleImage!,
                width: 112,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Icon(Icons.broken_image, size: 33),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
