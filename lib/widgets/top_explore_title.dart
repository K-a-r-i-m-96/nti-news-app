import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class TopExploreTitle extends StatelessWidget {
  final ArticleModel articleModel;
  const TopExploreTitle({super.key, required this.articleModel});
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 24, right: 32, left: 32),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                width: 366,
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
                clipBehavior: Clip.antiAlias,
                child: articleModel.articleImage?.isNotEmpty == true
                    ? Image.network(
                        articleModel.articleImage!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(child: Icon(Icons.broken_image)),
                      )
                    : const Center(child: Icon(Icons.broken_image)),
              ),
            ),
            Text(
              articleModel.articleTitle ?? 'Untitled article',
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 20),
              child: Row(
                children: [
                  Image.asset('assets/image/article_writer.png'),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text(
                      articleModel.articleAuthor ?? 'Unknown author',
                      style: TextStyle(color: Color(0xff6D6265)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
