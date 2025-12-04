import 'package:flutter/foundation.dart';
import '../services/favorites_service.dart';

/// Favorites Provider
/// 
/// Manages favorite cities state using Provider
class FavoritesProvider with ChangeNotifier {
  final FavoritesService _favoritesService = FavoritesService();
  List<String> _favorites = [];
  bool _isLoading = false;

  List<String> get favorites => _favorites;
  bool get isLoading => _isLoading;

  /// Load favorites from storage
  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    _favorites = await _favoritesService.getFavorites();
    _isLoading = false;
    notifyListeners();
  }

  /// Add city to favorites
  Future<void> addFavorite(String cityName) async {
    final success = await _favoritesService.addFavorite(cityName);
    if (success) {
      await loadFavorites();
    }
  }

  /// Remove city from favorites
  Future<void> removeFavorite(String cityName) async {
    final success = await _favoritesService.removeFavorite(cityName);
    if (success) {
      await loadFavorites();
    }
  }

  /// Check if city is favorite
  Future<bool> isFavorite(String cityName) async {
    return await _favoritesService.isFavorite(cityName);
  }
}

