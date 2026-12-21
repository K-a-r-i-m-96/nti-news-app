import 'package:flutter/material.dart';

class SliderNews extends StatefulWidget {
  const SliderNews({super.key});

  @override
  State<SliderNews> createState() => _SliderNewsState();
}

class _SliderNewsState extends State<SliderNews> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  final List<String> images = [
    'assets/image/Image.png',
    'assets/image/Image.png',
    'assets/image/Image.png',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 440,
          height: 274,
          child: PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 32, right: 20),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          fit: BoxFit.contain,
                          image: AssetImage(images[index]),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 16,
                      left: 0,
                      right: 0,
                      height: 66,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.3),
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(8),
                          ),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.only(top: 9),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                'Experience the Serenity of\nJapan\'s Traditional Countryside',
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                'Luc Olinga',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(images.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 9,
              width: currentPage == index ? 9 : 9,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? Color(0xff2D5BD0)
                    : Color(0xffDEDBDB),
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
      ],
    );
  }
}
