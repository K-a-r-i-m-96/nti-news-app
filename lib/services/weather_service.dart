import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:news_app/models/weather_model.dart';

class WeatherService {
  final Dio dio = Dio();

  Future<WeatherModel> getWeather() async {
    Response response = await dio.get(
      'https://api.weatherapi.com/v1/current.json',
      queryParameters: {
        'key':
            dotenv.env['WEATHER_API_KEY'] ??
            (throw StateError('WEATHER_API_KEY is missing from .env')),
        'q': 'zagazig',
      },
    );

    Map<String, dynamic> jsonData = response.data;
    Map<String, dynamic> weatherData = jsonData['current'];

    WeatherModel weatherModel = WeatherModel.fromJson(weatherData);
    return weatherModel;
  }
}
