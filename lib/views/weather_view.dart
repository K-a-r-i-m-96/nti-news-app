import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_app/models/weather_model.dart';
import 'package:news_app/widgets/news_app_bar.dart';

class WeatherView extends StatelessWidget {
  final Future<WeatherModel> weather;
  WeatherView({required this.weather});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NewsAppBar(),
          FutureBuilder<WeatherModel>(
            future: weather,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              if (!snapshot.hasData) {
                return const Center(child: Text('No weather data available'));
              }

              final weatherData = snapshot.data!;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24),
                    Text(
                      'Cairo - EG',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${weatherData.tempC.round()}',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Icon(Icons.sunny, color: Color(0xffFFD324), size: 76),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Text(
                        'Clear - Clear Sky',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      'Feels like 28',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 55),
                      child: SizedBox(
                        width: 367,
                        height: 179,
                        child: Row(
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SvgPicture.asset('assets/svg/temperature.svg'),
                                SvgPicture.asset('assets/svg/uv.svg'),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      '${weatherData.tempF.round()}\u00B0F',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xff2D5BD0),
                                      ),
                                    ),
                                    Text(
                                      'Fahrenheit',
                                      style: TextStyle(
                                        color: Color(0xffA098AE),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text(
                                      '${weatherData.uv.round()}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xff2D5BD0),
                                      ),
                                    ),
                                    Text(
                                      'UV Index',
                                      style: TextStyle(
                                        color: Color(0xffA098AE),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(width: 70),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SvgPicture.asset('assets/svg/pressure.svg'),
                                SvgPicture.asset('assets/svg/humidity.svg'),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      '${weatherData.pressure.round()} mp/h',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xff2D5BD0),
                                      ),
                                    ),
                                    Text(
                                      'Pressure',
                                      style: TextStyle(
                                        color: Color(0xffA098AE),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text(
                                      '${weatherData.humidity}%',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xff2D5BD0),
                                      ),
                                    ),
                                    Text(
                                      'Humidity',
                                      style: TextStyle(
                                        color: Color(0xffA098AE),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
