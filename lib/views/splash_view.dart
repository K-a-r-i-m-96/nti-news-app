import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/views/welcome_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  bool isVisible = false;
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        isVisible = true;
      });
    });
    Future.delayed(Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => WelcomeView()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(color: Color(0xffe9eefa)),
        child: AnimatedOpacity(
          opacity: isVisible ? 1 : 0,
          duration: Duration(seconds: 2),
          child: Center(
            child: SvgPicture.asset(
              'assets/svg/splash.svg',
              width: 176,
              height: 50,
            ),
          ),
        ),
      ),
    );
  }
}
