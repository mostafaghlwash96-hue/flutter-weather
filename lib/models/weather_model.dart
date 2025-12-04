/// Weather Model
/// 
/// Represents the weather data structure from OpenWeatherMap API
class WeatherModel {
  final String cityName;
  final double temperature;
  final double feelsLike;
  final String description;
  final String main;
  final int humidity;
  final double windSpeed;
  final int sunrise;
  final int sunset;
  final String icon;
  final int timezone;
  final int dt;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.description,
    required this.main,
    required this.humidity,
    required this.windSpeed,
    required this.sunrise,
    required this.sunset,
    required this.icon,
    required this.timezone,
    required this.dt,
  });

  /// Factory constructor to create WeatherModel from JSON
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'] ?? 'Unknown',
      temperature: (json['main']?['temp'] ?? 0).toDouble(),
      feelsLike: (json['main']?['feels_like'] ?? 0).toDouble(),
      description: json['weather']?[0]?['description'] ?? 'N/A',
      main: json['weather']?[0]?['main'] ?? 'N/A',
      humidity: json['main']?['humidity'] ?? 0,
      windSpeed: (json['wind']?['speed'] ?? 0).toDouble(),
      sunrise: json['sys']?['sunrise'] ?? 0,
      sunset: json['sys']?['sunset'] ?? 0,
      icon: json['weather']?[0]?['icon'] ?? '01d',
      timezone: json['timezone'] ?? 0,
      dt: json['dt'] ?? 0,
    );
  }

  /// Convert WeatherModel to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'temperature': temperature,
      'feelsLike': feelsLike,
      'description': description,
      'main': main,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'sunrise': sunrise,
      'sunset': sunset,
      'icon': icon,
      'timezone': timezone,
      'dt': dt,
    };
  }

  /// Get weather icon URL from OpenWeatherMap
  String get iconUrl => 'https://openweathermap.org/img/wn/$icon@2x.png';
}

