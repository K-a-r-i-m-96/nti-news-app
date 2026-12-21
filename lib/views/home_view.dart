import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/widgets/most_popular_list.dart';
import 'package:news_app/widgets/news_app_bar.dart';
import 'package:news_app/widgets/slider_news.dart';

class HomeView extends StatelessWidget {
  final Future<List<ArticleModel>> future;
  const HomeView({super.key, required this.future});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NewsAppBar(),
        Column(
          children: [
            SliderNews(),
            Padding(
              padding: const EdgeInsets.only(top: 8, right: 12, left: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Most Popular',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'See More',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff2D5BD0),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            MostPopularList(future: future),
          ],
        ),
      ],
    );
  }
}
