/*import 'package:flutter/material.dart';

class NavigationBarWidget extends StatefulWidget {
  int selectedIndex;
  List pages;
  NavigationBarWidget({required this.selectedIndex, required this.pages});

  @override
  State<NavigationBarWidget> createState() => _NavigationBarWidgetState();
}

class _NavigationBarWidgetState extends State<NavigationBarWidget> {
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      animationDuration: Duration(milliseconds: 300),
      onDestinationSelected: (index) {
        setState(() {
          widget.selectedIndex = index;
        });
      },
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      selectedIndex: widget.selectedIndex,
      height: 80,
      backgroundColor: Color(0xffFCE9EE),
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          label: '',
          selectedIcon: Container(
            width: 98,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.home_outlined, color: Colors.white),
                  Text('Home', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          label: '',
          selectedIcon: Container(
            width: 98,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.home_outlined, color: Colors.white),
                  Text('Home', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          label: '',
          selectedIcon: Container(
            width: 98,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.home_outlined, color: Colors.white),
                  Text('Home', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}*/
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class NavigationBarWidget extends StatelessWidget {
  const NavigationBarWidget({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

  static const double _iconSize = 24;
  static const int _weatherTabIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: const BoxDecoration(
        color: Color(0xffFCE9EE),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: GNav(
        selectedIndex: selectedIndex,
        onTabChange: onTap,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        gap: 7,
        iconSize: _iconSize,
        color: Colors.black,
        activeColor: Colors.white,
        tabBackgroundColor: const Color(0xff211F1F),
        tabBorderRadius: 24,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        duration: const Duration(milliseconds: 400),
        curve: Easing.emphasizedAccelerate,
        textStyle: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        tabs: [
          GButton(icon: Icons.home_outlined, text: 'Home'),
          GButton(icon: Icons.public, text: 'Explore'),
          GButton(icon: Icons.menu_book_outlined, text: 'Library'),
          GButton(
            icon: Icons.cloud,
            leading: SvgPicture.asset(
              // Tapped -> filled white icon, not tapped -> black outline icon.
              selectedIndex == _weatherTabIndex
                  ? 'assets/svg/weather2.svg'
                  : 'assets/svg/weather.svg',

              width: _iconSize,
              height: _iconSize,
              fit: BoxFit.contain,
            ),
            text: 'Weather',
          ),
        ],
      ),
    );
  }
}
