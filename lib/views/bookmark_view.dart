import 'package:flutter/material.dart';
class BookmarkView extends StatelessWidget {
  const BookmarkView({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 430,
          height: 122,
          decoration: BoxDecoration(color: Color(0xffe9eefa)),
          child: Padding(
            padding: const EdgeInsets.only(top: 60),
            child: Center(
              child: Text(
                'Bookmark',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        // BookmarkArticlesList(),
      ],
    );
  }
}
