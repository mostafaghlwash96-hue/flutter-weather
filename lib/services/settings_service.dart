import 'package:shared_preferences/shared_preferences.dart';

/// Settings Service
/// 
/// Handles app settings using SharedPreferences
class SettingsService {
  static const String _unitKey = 'temperature_unit';
  static const String _defaultUnit = 'metric'; // Default to Celsius

  /// Get temperature unit ('metric' for °C, 'imperial' for °F)
  Future<String> getTemperatureUnit() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_unitKey) ?? _defaultUnit;
    } catch (e) {
      return _defaultUnit;
    }
  }

  /// Set temperature unit
  Future<bool> setTemperatureUnit(String unit) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(_unitKey, unit);
    } catch (e) {
      return false;
    }
  }

  /// Get unit symbol
  String getUnitSymbol(String unit) {
    return unit == 'metric' ? '°C' : '°F';
  }
}

