# Travex 🗺️

A Flutter-based travel and mapping application that provides location-based services and product discovery features.

## 📱 Features

- **Interactive Maps**: Google Maps integration with real-time location tracking
- **Location Services**: Automatic user location detection with fallback to default location
- **Product Discovery**: Browse and explore travel-related products
- **Cross-Platform**: Supports Android, iOS, Web, Windows, Linux, and macOS
- **Material 3 Design**: Modern UI following Google's latest design principles

## 🚀 Getting Started

### Prerequisites

- [Flutter](https://flutter.dev/docs/get-started/install) (SDK ^3.10.4)
- [Dart](https://dart.dev/get-dart) (included with Flutter)
- Android Studio / VS Code with Flutter extensions
- Google Maps API key

### Installation

1. **Clone the repository**

   ```bash
   git clone <your-repository-url>
   cd travex
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Configure Google Maps API**

   **For Android:**
   - Get a Google Maps API key from [Google Cloud Console](https://console.cloud.google.com/)
   - Add the API key to `android/app/src/main/AndroidManifest.xml`:

   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_API_KEY_HERE"/>
   ```

   **For iOS:**
   - Add your API key to `ios/Runner/AppDelegate.swift`

4. **Run the app**
   ```bash
   flutter run
   ```

## 📦 Dependencies

### Main Dependencies

- **google_maps_flutter** (^2.14.0) - Google Maps integration
- **geolocator** (^12.0.0) - Location services and positioning
- **geocoding** (^3.0.0) - Address to coordinates conversion
- **http** (^1.6.0) - HTTP requests for API communication
- **cached_network_image** (^3.4.1) - Efficient image loading and caching
- **flutter_spinkit** (^5.2.2) - Loading animations
- **cupertino_icons** (^1.0.8) - iOS-style icons

### Development Dependencies

- **flutter_test** - Testing framework
- **flutter_lints** - Code analysis and linting

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point
├── features/
│   ├── Map/
│   │   └── screens/
│   │       └── map_screen.dart  # Main map interface
│   └── Products/
│       └── screens/
│           └── products_screen.dart  # Product discovery screen
android/                         # Android-specific configuration
ios/                            # iOS-specific configuration
web/                           # Web-specific configuration
windows/                       # Windows-specific configuration
linux/                         # Linux-specific configuration
macos/                         # macOS-specific configuration
```

## 🔧 Configuration

### Android Configuration

- **Permissions**: Location, Internet, Network State
- **ProGuard**: Disabled for Google Maps compatibility in release builds
- **Network Security**: Custom configuration for Google Maps API access
- **Minimum SDK**: Check `android/app/build.gradle` for current requirements

### iOS Configuration

- Location permissions configured in `Info.plist`
- Google Maps integration via AppDelegate

## 🌟 Key Features Explained

### Map Screen

- **Default Location**: Shows New York City initially
- **Location Detection**: Automatically detects and centers on user's location
- **Permission Handling**: Gracefully handles location permission denials
- **Fallback Mechanism**: Uses default location if GPS is unavailable
- **Interactive Controls**: Zoom, compass, and location button
- **Markers**: Visual indicators for user and default locations

### Location Services

- **Geolocator Integration**: Robust location detection with timeout handling
- **Permission Management**: Automatic permission requests with user-friendly fallbacks
- **Error Handling**: Comprehensive error handling for various location service states
- **Performance**: Optimized location updates with configurable accuracy

## 🔨 Building for Production

### Release Build (Android)

```bash
flutter build apk --release
```

### Release Build (iOS)

```bash
flutter build ios --release
```

### Web Build

```bash
flutter build web
```

## 🧪 Testing

Run the test suite:

```bash
flutter test
```

## 🚀 Development

### Adding New Features

1. Create feature-specific directories under `lib/features/`
2. Follow the existing naming conventions
3. Implement proper error handling and loading states
4. Add comprehensive documentation

### Code Style

- Follow Flutter/Dart conventions
- Use meaningful variable and function names
- Comment complex logic
- Maintain consistent formatting

## 📱 Platform Support

- ✅ Android (API 21+)
- ✅ iOS (iOS 12+)
- ✅ Web (Chrome, Firefox, Safari, Edge)
- ✅ Windows (Windows 10+)
- ✅ Linux (Ubuntu 18.04+)
- ✅ macOS (macOS 10.14+)

## 🔒 Permissions

### Android

- `ACCESS_FINE_LOCATION` - For precise location detection
- `ACCESS_COARSE_LOCATION` - For approximate location detection
- `INTERNET` - For map tiles and API communication
- `ACCESS_NETWORK_STATE` - For network connectivity checks

### iOS

- Location permissions handled through Info.plist configuration

## 📈 Performance

- **Optimized Maps**: Efficient map rendering with proper resource management
- **Image Caching**: Cached network images for improved performance
- **Location Updates**: Optimized location polling with appropriate intervals
- **Memory Management**: Proper disposal of controllers and streams

## 🐛 Troubleshooting

### Common Issues

1. **Map not loading in release mode**
   - Ensure ProGuard rules are properly configured
   - Verify Google Maps API key is correctly set

2. **Location permission errors**
   - Check device location settings
   - Verify app has location permissions
   - Ensure location services are enabled

3. **Build issues**
   - Run `flutter clean && flutter pub get`
   - Update dependencies with `flutter pub upgrade`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👥 Authors

- **Your Name** - Initial work

## 🙏 Acknowledgments

- Google Maps Platform for mapping services
- Flutter team for the amazing framework
- Open source community for various packages and tools

---

**Made with ❤️ and Flutter**
