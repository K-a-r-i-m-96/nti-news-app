import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NewsAppBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 122,
      decoration: BoxDecoration(color: Color(0xffe9eefa)),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 40,
          left: 32,
          right: 32,
          bottom: 10,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning,\nAhmed Saber',
                  style: TextStyle(fontSize: 14, color: Color(0xff6D6265)),
                ),
                Text(
                  'Sun 9 April, 2023',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            Row(
              children: [
                SvgPicture.asset('assets/svg/☀️.svg'),
                Text(
                  'Sunny 32\u00B0C',
                  style: TextStyle(fontSize: 14, color: Color(0xff6D6265)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
