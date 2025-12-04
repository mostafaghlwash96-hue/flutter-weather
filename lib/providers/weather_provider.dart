import 'package:flutter/foundation.dart';
import '../models/weather_model.dart';
import '../services/api_service.dart';

/// Weather Provider
/// 
/// Manages weather data state using Provider
class WeatherProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  WeatherModel? _currentWeather;
  bool _isLoading = false;
  String? _errorMessage;
  String _currentUnit = 'metric';

  WeatherModel? get currentWeather => _currentWeather;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get currentUnit => _currentUnit;

  /// Fetch weather by city name
  Future<void> fetchWeatherByCity(String cityName, String unit) async {
    _isLoading = true;
    _errorMessage = null;
    _currentUnit = unit;
    notifyListeners();

    try {
      _currentWeather = await _apiService.getWeatherByCity(cityName, unit);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _currentWeather = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clear current weather data
  void clearWeather() {
    _currentWeather = null;
    _errorMessage = null;
    notifyListeners();
  }
}

