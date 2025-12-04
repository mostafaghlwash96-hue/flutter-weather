import 'package:flutter/foundation.dart';
import '../services/settings_service.dart';

/// Settings Provider
/// 
/// Manages app settings state using Provider
class SettingsProvider with ChangeNotifier {
  final SettingsService _settingsService = SettingsService();
  String _temperatureUnit = 'metric';
  bool _isLoading = false;

  String get temperatureUnit => _temperatureUnit;
  bool get isLoading => _isLoading;
  String get unitSymbol => _settingsService.getUnitSymbol(_temperatureUnit);

  /// Load settings from storage
  Future<void> loadSettings() async {
    _isLoading = true;
    notifyListeners();

    _temperatureUnit = await _settingsService.getTemperatureUnit();
    _isLoading = false;
    notifyListeners();
  }

  /// Set temperature unit
  Future<void> setTemperatureUnit(String unit) async {
    final success = await _settingsService.setTemperatureUnit(unit);
    if (success) {
      _temperatureUnit = unit;
      notifyListeners();
    }
  }

  /// Toggle between metric and imperial
  Future<void> toggleTemperatureUnit() async {
    final newUnit = _temperatureUnit == 'metric' ? 'imperial' : 'metric';
    await setTemperatureUnit(newUnit);
  }
}

