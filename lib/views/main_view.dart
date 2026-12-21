import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/models/weather_model.dart';
import 'package:news_app/services/article_service.dart';
import 'package:news_app/services/weather_service.dart';
import 'package:news_app/views/home_view.dart';
import 'package:news_app/views/explore_view.dart';
import 'package:news_app/views/bookmark_view.dart';
import 'package:news_app/views/weather_view.dart';
import 'package:news_app/widgets/navigation_bar_widget.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});
  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  late Future<List<ArticleModel>> homeFuture;
  late Future<List<ArticleModel>> exploreFuture;
  int currentPageIndex = 0;
  String selectedCategory = 'general';
  late Future<WeatherModel> weather;

  @override
  void initState() {
    super.initState();
    final service = ArticleService();
    homeFuture = service.getArticles(category: 'general');
    exploreFuture = service.getArticles(category: selectedCategory);
    weather = WeatherService().getWeather();
  }

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
      exploreFuture = ArticleService().getArticles(category: category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentPageIndex,
        children: [
          HomeView(future: homeFuture),
          ExploreView(
            future: exploreFuture,
            selectedCategory: selectedCategory,
            onCategorySelected: selectCategory,
          ),
          const BookmarkView(),
          WeatherView(weather: weather),
        ],
      ),
      bottomNavigationBar: NavigationBarWidget(
        selectedIndex: currentPageIndex,
        onTap: (index) => setState(() => currentPageIndex = index),
      ),
      /*GNav(
        hoverColor: Colors.grey, // tab button hover color
        haptic: true, // haptic feedback
        // tab button border
        // tab button border
        // tab button shadow
        tabBorderRadius: 50,
        curve: Curves.easeOutExpo, // tab animation curves
        gap: 7, // the tab button gap between icon and text
        color: Colors.grey[800], // unselected icon color
        activeColor: Colors.white, // selected icon and text color
        iconSize: 24, // tab button icon size
        tabBackgroundColor: Colors.black, // selected tab background color
        padding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ), // navigation bar padding

        onTabChange: (index) => {
          setState(() {
            currentPageIndex = index;
          }),
        },
        backgroundColor: Color(0xffFCE9EE),
        tabs: [
          GButton(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            margin: EdgeInsets.only(top: 16, bottom: 16, left: 32),

            icon: Icons.home,
            text: 'Home',
          ),
          GButton(
            icon: Icons.home,
            text: 'Explore',
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            margin: EdgeInsets.only(top: 16, bottom: 16),
          ),
          GButton(
            icon: Icons.home,
            text: 'Bookmark',
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            margin: EdgeInsets.only(top: 16, bottom: 16),
          ),
          GButton(
            icon: Icons.home,
            text: 'Weather',
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            margin: EdgeInsets.only(top: 16, bottom: 16, right: 32),
          ),
        ],
      ),*/
    );
  }
}
