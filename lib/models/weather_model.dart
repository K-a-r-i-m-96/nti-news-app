class WeatherModel {
  double tempC;
  double tempF;
  double uv;
  double pressure;
  int humidity;
  WeatherModel({
    required this.tempF,
    required this.tempC,
    required this.uv,
    required this.pressure,
    required this.humidity,
  });

  factory WeatherModel.fromJson(json) {
    return WeatherModel(
      tempF: json["temp_f"],
      tempC: json["temp_c"],
      uv: json["uv"],
      pressure: json["pressure_mb"],
      humidity: json["humidity"],
    );
  }
}
