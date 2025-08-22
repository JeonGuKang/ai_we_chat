# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application called "ai_we_chat" - a starting point Flutter project with a simple counter demo app. The project follows standard Flutter project structure and uses Dart SDK ^3.9.0.

## Development Commands

### Setup and Dependencies
```bash
flutter pub get              # Install dependencies
flutter pub upgrade          # Upgrade dependencies
flutter pub outdated         # Check for outdated packages
```

### Running the Application
```bash
# Development environment
flutter run --flavor dev --dart-define=ENVIRONMENT=dev
flutter run --flavor dev --dart-define=ENVIRONMENT=dev -d android
flutter run --flavor dev --dart-define=ENVIRONMENT=dev -d ios

# Production environment  
flutter run --flavor prod --dart-define=ENVIRONMENT=prod
flutter run --flavor prod --dart-define=ENVIRONMENT=prod -d android
flutter run --flavor prod --dart-define=ENVIRONMENT=prod -d ios

# Legacy commands (defaults to dev)
flutter run                  # Run on connected device/emulator
flutter run -d chrome       # Run on Chrome (web)
flutter run -d android      # Run on Android device/emulator
flutter run -d ios          # Run on iOS device/simulator
```

### Testing
```bash
flutter test                 # Run all tests
flutter test test/widget_test.dart  # Run specific test file
```

### Code Quality and Analysis
```bash
flutter analyze             # Run static analysis
flutter format .            # Format all Dart files
flutter format lib/         # Format specific directory
```

### Building
```bash
# Development builds
flutter build apk --flavor dev --dart-define=ENVIRONMENT=dev
flutter build ios --flavor dev --dart-define=ENVIRONMENT=dev
flutter build appbundle --flavor dev --dart-define=ENVIRONMENT=dev

# Production builds
flutter build apk --flavor prod --dart-define=ENVIRONMENT=prod
flutter build ios --flavor prod --dart-define=ENVIRONMENT=prod
flutter build appbundle --flavor prod --dart-define=ENVIRONMENT=prod

# Web builds (no flavors)
flutter build web          # Build web app
```

## Project Structure

- `lib/main.dart` - Entry point with MyApp and MyHomePage widgets implementing a simple counter
- `lib/config/environment.dart` - Environment configuration class for managing dev/prod settings
- `test/widget_test.dart` - Widget tests for the counter functionality
- `android/` - Android-specific configuration with build flavors (dev/prod)
- `ios/` - iOS-specific configuration with separate xcconfig files
- `.env.dev` - Development environment variables
- `.env.prod` - Production environment variables
- `.env.example` - Example environment file template
- `pubspec.yaml` - Project configuration and dependencies

## Environment Configuration

The project uses `flutter_dotenv` to manage environment-specific configurations:

### Environment Files
- `.env.dev` - Development settings (API URLs, debug flags, etc.)
- `.env.prod` - Production settings
- `.env.example` - Template for creating environment files

### Build Flavors
- **Android**: `dev` and `prod` flavors with different app IDs and names
- **iOS**: Separate xcconfig files for each environment

### Environment Variables
Access environment variables through the `AppEnvironment` class:
```dart
AppEnvironment.appName        // App name from env
AppEnvironment.apiBaseUrl     // API base URL
AppEnvironment.debugMode      // Debug mode flag
AppEnvironment.isProduction   // Check if production
AppEnvironment.isDevelopment  // Check if development
```

## Dependencies

Current dependencies:
- `flutter` - Flutter SDK
- `cupertino_icons: ^1.0.8` - iOS-style icons
- `flutter_dotenv: ^5.1.0` - Environment variable management

Dev dependencies:
- `flutter_test` - Testing framework
- `flutter_lints: ^5.0.0` - Linting rules

## Code Conventions

The project uses:
- Standard Flutter/Dart conventions
- `flutter_lints` package for code quality
- Material Design components
- StatefulWidget pattern for the main page