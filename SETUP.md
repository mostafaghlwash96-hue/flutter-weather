# Quick Setup Guide

## Prerequisites
- Flutter SDK 3.0+ installed
- Android Studio / VS Code with Flutter extensions
- OpenWeatherMap API key (already configured in the project)

## Installation Steps

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the app**
   ```bash
   flutter run
   ```

3. **Build APK**
   ```bash
   flutter build apk --release
   ```

## API Key Configuration

The API key is already set in `lib/config/api_config.dart`. 

**For production:**
- Consider adding `lib/config/api_config.dart` to `.gitignore`
- Use environment variables or secure storage

## Testing the App

1. **Search for a city**: Enter a city name (e.g., "London", "New York", "Tokyo")
2. **View weather details**: Tap on search result or favorite
3. **Add to favorites**: Tap the heart icon on weather details page
4. **Change settings**: Go to Settings and toggle between °C and °F
5. **View favorites**: Navigate to Favorites from home screen

## Troubleshooting

- **Package errors**: Run `flutter pub get` again
- **API errors**: Check your internet connection and API key
- **Build errors**: Run `flutter clean` then `flutter pub get`

