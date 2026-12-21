import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class ArticleView extends StatelessWidget {
  final ArticleModel articleModel;
  const ArticleView({super.key, required this.articleModel});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network(
            articleModel.articleImage ?? '',
            fit: BoxFit.cover,
            width: double.infinity,
            errorBuilder: (context, error, stackTrace) =>
                Image.asset('assets/image/explore1.png', fit: BoxFit.cover),
          ),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Container(
              height: 580,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(24),
                  topLeft: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    height: 68,
                    decoration: BoxDecoration(
                      color: Color(0xffF3EBE9),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(24),
                        topLeft: Radius.circular(24),
                      ),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 210, left: 20),
                          child: IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Icon(Icons.arrow_back),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Icon(Icons.favorite_border),
                        ),
                        Icon(Icons.share_outlined),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: 32,
                        left: 32,
                        top: 6,
                      ),
                      child: ListView(
                        children: [
                          Text(
                            articleModel.articleTitle ?? 'Untitled article',
                            style: TextStyle(
                              fontSize: 29,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16, bottom: 24),
                            child: Row(
                              children: [
                                Image.asset('assets/image/article_writer.png'),
                                Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: Text(
                                    'Harry Harper · Apr 12, 2023',
                                    style: TextStyle(color: Color(0xff6D6265)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            articleModel.articleContent??'',
                            style: TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
