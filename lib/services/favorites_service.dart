import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';

/// Favorites Service
/// 
/// Handles saving and retrieving favorite cities using SharedPreferences
class FavoritesService {
  static const String _favoritesKey = 'favorite_cities';

  /// Get all favorite cities
  Future<List<String>> getFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = prefs.getStringList(_favoritesKey) ?? [];
      return favoritesJson;
    } catch (e) {
      return [];
    }
  }

  /// Add a city to favorites
  Future<bool> addFavorite(String cityName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();
      
      if (!favorites.contains(cityName)) {
        favorites.add(cityName);
        return await prefs.setStringList(_favoritesKey, favorites);
      }
      return true; // Already in favorites
    } catch (e) {
      return false;
    }
  }

  /// Remove a city from favorites
  Future<bool> removeFavorite(String cityName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();
      favorites.remove(cityName);
      return await prefs.setStringList(_favoritesKey, favorites);
    } catch (e) {
      return false;
    }
  }

  /// Check if a city is in favorites
  Future<bool> isFavorite(String cityName) async {
    final favorites = await getFavorites();
    return favorites.contains(cityName);
  }
}

