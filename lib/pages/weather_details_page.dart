import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/weather_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/settings_provider.dart';
import '../models/weather_model.dart';

/// Weather Details Page
/// 
/// Displays detailed weather information for a selected city
class WeatherDetailsPage extends StatefulWidget {
  const WeatherDetailsPage({super.key});

  @override
  State<WeatherDetailsPage> createState() => _WeatherDetailsPageState();
}

class _WeatherDetailsPageState extends State<WeatherDetailsPage> {
  bool _isFavorite = false;
  String? _cityName;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    final weatherProvider = Provider.of<WeatherProvider>(context, listen: false);
    if (weatherProvider.currentWeather != null) {
      _cityName = weatherProvider.currentWeather!.cityName;
      final favoritesProvider = Provider.of<FavoritesProvider>(context, listen: false);
      _isFavorite = await favoritesProvider.isFavorite(_cityName!);
      setState(() {});
    }
  }

  Future<void> _toggleFavorite() async {
    if (_cityName == null) return;

    final favoritesProvider = Provider.of<FavoritesProvider>(context, listen: false);
    final wasFavorite = _isFavorite;
    
    if (_isFavorite) {
      await favoritesProvider.removeFavorite(_cityName!);
    } else {
      await favoritesProvider.addFavorite(_cityName!);
    }
    
    setState(() {
      _isFavorite = !_isFavorite;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(wasFavorite ? 'Removed from favorites' : 'Added to favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  String _formatTime(int timestamp, int timezone) {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(
      (timestamp + timezone) * 1000,
      isUtc: true,
    );
    return DateFormat('HH:mm').format(dateTime);
  }

  String _formatLocalTime(int timezone) {
    final now = DateTime.now().toUtc();
    final localTime = now.add(Duration(seconds: timezone));
    return DateFormat('HH:mm:ss').format(localTime);
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final weather = weatherProvider.currentWeather;

    if (weatherProvider.isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Weather Details')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (weather == null || weatherProvider.errorMessage != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Weather Details')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
              const SizedBox(height: 16),
              Text(
                weatherProvider.errorMessage ?? 'No weather data available',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      );
    }

    final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);
    final unitSymbol = settingsProvider.unitSymbol;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Details'),
        actions: [
          IconButton(
            icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: _toggleFavorite,
            tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // City Name
            Text(
              weather.cityName,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // Local Time
            Text(
              'Local Time: ${_formatLocalTime(weather.timezone)}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),

            // Weather Icon
            Image.network(
              weather.iconUrl,
              width: 120,
              height: 120,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.wb_sunny, size: 120);
              },
            ),
            const SizedBox(height: 16),

            // Temperature
            Text(
              '${weather.temperature.toStringAsFixed(1)}$unitSymbol',
              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // Description
            Text(
              weather.description.toUpperCase(),
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 32),

            // Weather Details Card
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildDetailRow(
                      Icons.thermostat,
                      'Feels Like',
                      '${weather.feelsLike.toStringAsFixed(1)}$unitSymbol',
                    ),
                    const Divider(),
                    _buildDetailRow(
                      Icons.water_drop,
                      'Humidity',
                      '${weather.humidity}%',
                    ),
                    const Divider(),
                    _buildDetailRow(
                      Icons.air,
                      'Wind Speed',
                      '${weather.windSpeed.toStringAsFixed(1)} m/s',
                    ),
                    const Divider(),
                    _buildDetailRow(
                      Icons.wb_twilight,
                      'Sunrise',
                      _formatTime(weather.sunrise, weather.timezone),
                    ),
                    const Divider(),
                    _buildDetailRow(
                      Icons.wb_twilight,
                      'Sunset',
                      _formatTime(weather.sunset, weather.timezone),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

