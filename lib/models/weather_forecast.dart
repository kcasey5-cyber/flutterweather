
import 'package:intl/intl.dart';

class WeatherForecast {
  final String cityName;
  final List<Forecast> list;

  WeatherForecast({required this.cityName, required this.list});

  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    return WeatherForecast(
      cityName: json['city']['name'],
      list: (json['list'] as List)
          .map((item) => Forecast.fromJson(item))
          .toList(),
    );
  }
}

class Forecast {
  final int dt;
  final double temp;
  final String main;
  final String description;
  final String icon;

  Forecast({
    required this.dt,
    required this.temp,
    required this.main,
    required this.description,
    required this.icon,
  });

  factory Forecast.fromJson(Map<String, dynamic> json) {
    return Forecast(
      dt: json['dt'],
      temp: json['main']['temp'].toDouble(),
      main: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      icon: json['weather'][0]['icon'],
    );
  }

  String get time {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(dt * 1000);
    return DateFormat.j().format(dateTime);
  }
}
