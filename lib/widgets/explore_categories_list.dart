import 'package:flutter/material.dart';
import 'package:news_app/widgets/explore_category.dart';

class ExploreCategoriesList extends StatefulWidget {
  const ExploreCategoriesList({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;
  @override
  State<ExploreCategoriesList> createState() => _ExploreCategoriesListState();
}

class _ExploreCategoriesListState extends State<ExploreCategoriesList> {
  final List<Map<String, String>> categories = const [
    {'label': 'General', 'value': 'general'},
    {'label': 'Tech', 'value': 'technology'},
    {'label': 'Business', 'value': 'business'},
    {'label': 'Health', 'value': 'health'},
    {'label': 'Sports', 'value': 'sports'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: EdgeInsets.only(left: 32),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return ExploreCategory(
            exploreTitle: categories[index]['label']!,
            isSelected: widget.selectedCategory == categories[index]['value'],
            onSelected: (selected) {
              if (selected) {
                widget.onCategorySelected(categories[index]['value']!);
              }
            },
          );
        },
        separatorBuilder: (context, index) => SizedBox(width: 1),
        itemCount: categories.length,
      ),
    );
  }
}
