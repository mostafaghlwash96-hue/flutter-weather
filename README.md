# Weather App - Flutter Multi-Page Application

A beautiful and functional Flutter mobile application that retrieves and displays real-time weather data using the OpenWeatherMap Current Weather API. The app allows users to search for any city, view detailed weather information, save favorite cities, and configure settings such as temperature units (°C / °F).

---

## 📋 Project Information

**Student Name:** Mostafa Ali  
**Student ID:** 2305616  
**Project Type:** Flutter Multi-Page Weather Application  
**API Used:** OpenWeatherMap Current Weather Data API

---

## ✨ Features

### 🏠 Home / Search Screen
- **City Search**: Search for weather by city name with real-time API integration
- **Search History**: Automatically saves last 5 searched cities for quick access
- **Quick Navigation**: Easy access to favorites and settings from the home screen
- **Empty State**: User-friendly empty state when no searches have been made
- **Error Handling**: Displays clear error messages for invalid cities or network issues

### 🌤️ Weather Details Screen
Displays comprehensive weather information including:
- **City Name**: Current city being viewed
- **Local Time**: Displays local time based on city timezone
- **Temperature**: Current temperature with unit symbol (°C or °F)
- **Weather Icon**: Visual weather icon from OpenWeatherMap API
- **Weather Description**: Text description of current weather conditions
- **"Feels Like" Temperature**: Perceived temperature
- **Humidity**: Percentage of humidity in the air
- **Wind Speed**: Wind speed in meters per second (m/s)
- **Sunrise Time**: Local sunrise time
- **Sunset Time**: Local sunset time
- **Favorite Toggle**: Add or remove city from favorites with visual feedback

### ⭐ Favorites Screen
- **Favorite Cities List**: View all saved favorite cities in a scrollable list
- **Quick Weather Access**: Tap any favorite city to view its current weather
- **Remove Favorites**: Swipe or use delete button to remove cities from favorites
- **Pull to Refresh**: Refresh the favorites list
- **Empty State**: Helpful message when no favorites are saved yet

### ⚙️ Settings Screen
- **Temperature Unit Selection**:
  - **Metric (°C)**: Celsius temperature unit
  - **Imperial (°F)**: Fahrenheit temperature unit
- **App Information**: Version and API source information
- **Persistent Settings**: Settings are saved and restored on app restart

---

## 🛠️ Technical Stack

- **Framework**: Flutter 3.0+
- **Language**: Dart
- **State Management**: Provider (ChangeNotifier)
- **API Integration**: OpenWeatherMap Current Weather Data API
- **Local Storage**: SharedPreferences
- **HTTP Client**: http package (v1.1.0)
- **Date Formatting**: intl package (v0.19.0)
- **UI Framework**: Material Design 3

---

## 📁 Project Structure

```
weather/
├── lib/
│   ├── config/
│   │   └── api_config.dart          # API configuration and key management
│   ├── models/
│   │   └── weather_model.dart       # Weather data model (JSON parsing)
│   ├── services/
│   │   ├── api_service.dart         # OpenWeatherMap API integration
│   │   ├── favorites_service.dart   # Favorites storage management
│   │   └── settings_service.dart    # Settings storage management
│   ├── providers/
│   │   ├── weather_provider.dart    # Weather state management
│   │   ├── favorites_provider.dart  # Favorites state management
│   │   └── settings_provider.dart   # Settings state management
│   ├── pages/
│   │   ├── home_page.dart           # Home/Search screen
│   │   ├── weather_details_page.dart # Weather details screen
│   │   ├── favorites_page.dart      # Favorites screen
│   │   └── settings_page.dart       # Settings screen
│   └── main.dart                    # App entry point and routing
├── android/                         # Android platform files
├── web/                             # Web platform files
├── pubspec.yaml                     # Dependencies and project config
├── analysis_options.yaml            # Linting rules
└── README.md                        # This file
```

---

## 🚀 Setup Instructions

### Prerequisites

1. **Flutter SDK** (version 3.0 or higher)
   - Check installation: `flutter doctor`
   - Download: https://flutter.dev/docs/get-started/install
   - Verify: `flutter --version`

2. **Development Environment**
   - Android Studio / VS Code with Flutter extensions
   - Chrome browser (for web testing)
   - Android SDK (for Android builds)

3. **OpenWeatherMap API Key**
   - Sign up at: https://openweathermap.org/api
   - Get your free API key
   - **Note**: API key is already configured in the project

### Installation Steps

1. **Navigate to project directory**
   ```bash
   cd weather
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```
   This will install all required packages:
   - `http` - For API calls
   - `provider` - For state management
   - `shared_preferences` - For local storage
   - `intl` - For date/time formatting

3. **Configure API Key** (if needed)
   - Open `lib/config/api_config.dart`
   - Replace the `apiKey` value with your OpenWeatherMap API key:
   ```dart
   static const String apiKey = 'YOUR_API_KEY_HERE';
   ```
   - **Note**: The API key is already set. For production, consider using environment variables.

4. **Run the app**
   
   **For Web (Chrome):**
   ```bash
   flutter run -d chrome
   ```
   
   **For Android:**
   ```bash
   flutter run
   ```
   
   **For iOS (Mac only):**
   ```bash
   flutter run -d ios
   ```

### Building for Production

**Android APK:**
```bash
flutter build apk --release
```
The APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

**Split APK (smaller size per architecture):**
```bash
flutter build apk --split-per-abi
```

**Web Build:**
```bash
flutter build web
```
Output will be in: `build/web/`

---

## 🔌 API Usage

### OpenWeatherMap Current Weather API

**Endpoint:**
```
https://api.openweathermap.org/data/2.5/weather
```

**Method:** GET

**Parameters:**
- `q`: City name (e.g., "London", "Cairo", "New York")
- `appid`: Your API key
- `units`: `metric` (for °C) or `imperial` (for °F)

**Example API Call:**
```
GET https://api.openweathermap.org/data/2.5/weather?q=London&appid=YOUR_API_KEY&units=metric
```

**Response Fields Used:**
- `name`: City name
- `main.temp`: Temperature
- `main.feels_like`: Feels like temperature
- `main.humidity`: Humidity percentage
- `weather[0].description`: Weather description
- `weather[0].icon`: Weather icon code
- `wind.speed`: Wind speed
- `sys.sunrise`: Sunrise timestamp
- `sys.sunset`: Sunset timestamp
- `timezone`: Timezone offset in seconds
- `dt`: Current time timestamp

**API Documentation:**
https://openweathermap.org/current

---

## 🏗️ Architecture & Design Patterns

### State Management (Provider Pattern)

The app uses **Provider** for state management with three main providers:

1. **WeatherProvider**: Manages weather data state
   - Fetches weather data from API
   - Handles loading and error states
   - Stores current weather information

2. **FavoritesProvider**: Manages favorite cities
   - Loads favorites from local storage
   - Adds/removes favorites
   - Provides reactive updates to UI

3. **SettingsProvider**: Manages app settings
   - Stores temperature unit preference
   - Loads settings on app start
   - Updates UI when settings change

### Service Layer Pattern

Separate service classes handle business logic:

- **ApiService**: All API communication
- **FavoritesService**: Local storage operations for favorites
- **SettingsService**: Local storage operations for settings

### Model-View-Provider (MVP) Architecture

- **Models**: Data structures (`WeatherModel`)
- **Views**: UI screens (Pages)
- **Providers**: State management and business logic

---

## 📱 Code Documentation

### Key Files Explained

#### `lib/main.dart`
- App entry point
- Sets up Provider providers
- Configures MaterialApp with routes
- Defines app theme

#### `lib/services/api_service.dart`
- `getWeatherByCity()`: Fetches weather by city name
- `getWeatherByCoordinates()`: Fetches weather by lat/lon (optional)
- Error handling for network and API errors

#### `lib/models/weather_model.dart`
- `WeatherModel` class: Represents weather data
- `fromJson()`: Parses API response
- `toJson()`: Converts to JSON for storage
- `iconUrl`: Generates weather icon URL

#### `lib/pages/home_page.dart`
- Search functionality
- Search history management
- Navigation to other screens

#### `lib/pages/weather_details_page.dart`
- Displays comprehensive weather information
- Favorite toggle functionality
- Time formatting and display

#### `lib/pages/favorites_page.dart`
- Lists favorite cities
- Navigation to weather details
- Remove favorites functionality

#### `lib/pages/settings_page.dart`
- Temperature unit selection
- Settings persistence

---

## ⚠️ Error Handling

The app implements comprehensive error handling:

1. **Network Errors**
   - No internet connection detection
   - Timeout handling
   - User-friendly error messages

2. **API Errors**
   - 401 (Invalid API key): Clear error message
   - 404 (City not found): Helpful suggestion
   - Other HTTP errors: Generic error with status code

3. **Data Errors**
   - Missing fields in API response
   - Invalid data format
   - Null safety handling

4. **UI Error States**
   - Loading indicators during API calls
   - Error messages with retry options
   - Empty states for better UX

---

## 🎨 UI/UX Features

- **Material Design 3**: Modern, clean interface
- **Responsive Layout**: Works on different screen sizes
- **Loading States**: Visual feedback during data fetching
- **Error Messages**: Clear, actionable error messages
- **Empty States**: Helpful messages when no data is available
- **Smooth Navigation**: Named routes with back button support
- **Visual Feedback**: Snackbars for user actions
- **Icons**: Weather icons from OpenWeatherMap API

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.6
  http: ^1.1.0              # HTTP client for API calls
  provider: ^6.1.1          # State management
  shared_preferences: ^2.2.2 # Local storage
  intl: ^0.19.0             # Date/time formatting
```

---

## 🧪 Testing the App

### Manual Testing Checklist

1. **Search Functionality**
   - [ ] Search for a valid city (e.g., "London")
   - [ ] Search for invalid city (should show error)
   - [ ] Search history appears after searches
   - [ ] Tap on search history item works

2. **Weather Details**
   - [ ] All weather information displays correctly
   - [ ] Weather icon loads properly
   - [ ] Local time displays correctly
   - [ ] Temperature unit matches settings

3. **Favorites**
   - [ ] Add city to favorites
   - [ ] Remove city from favorites
   - [ ] Favorites persist after app restart
   - [ ] Navigate to weather from favorites

4. **Settings**
   - [ ] Change temperature unit to °C
   - [ ] Change temperature unit to °F
   - [ ] Settings persist after app restart
   - [ ] Weather updates when unit changes

5. **Error Handling**
   - [ ] No internet connection error
   - [ ] Invalid city error
   - [ ] API error handling

---

## 🔒 Security Notes

- **API Key**: Currently stored in `lib/config/api_config.dart`
- **Recommendation**: For production, use:
  - Environment variables
  - Secure storage
  - Add `api_config.dart` to `.gitignore`
  - Use backend proxy for API calls

---

## 📝 Code Quality

- **Clean Code**: Well-organized, readable code
- **Comments**: Comprehensive documentation
- **Naming Conventions**: Follows Dart/Flutter conventions
- **Error Handling**: Comprehensive error handling
- **Null Safety**: Full null safety support
- **Linting**: Follows Flutter linting rules

---

## 🚧 Future Enhancements

Potential features for future versions:

- [ ] GPS location support for current location weather
- [ ] Multi-language support (Arabic, English, etc.)
- [ ] 5-day weather forecast
- [ ] Dark mode theme
- [ ] Weather maps integration
- [ ] Push notifications for weather alerts
- [ ] Weather widgets for home screen
- [ ] Multiple cities comparison
- [ ] Weather history and trends
- [ ] Share weather information

---

## 📄 License

This project is created for educational purposes.

---

## 👤 Author

**Name:** Mostafa Ali  
**Student ID:** 2305616  
**Project:** Flutter Multi-Page Weather Application

---

## 📞 Support & Contact

For issues or questions about this project, please refer to:
- Flutter Documentation: https://flutter.dev/docs
- OpenWeatherMap API Docs: https://openweathermap.org/api

---

## 🙏 Acknowledgments

- **OpenWeatherMap** for providing the weather API
- **Flutter Team** for the amazing framework
- **Provider Package** for state management solution

---

**Last Updated:** 2024  
**Version:** 1.0.0

---

**Note**: Make sure to keep your API key secure. In production, consider using environment variables or secure storage solutions. Never commit API keys to public repositories.
