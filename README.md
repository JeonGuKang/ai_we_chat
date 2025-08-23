# AI We Chat

AI We Chat is a Flutter application that demonstrates modern Flutter development practices including state management with Riverpod and data modeling with Freezed.

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ^3.9.0
- Dart SDK ^3.9.0

### Installation
1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## 🏗️ Project Structure

```
lib/
├── config/           # Configuration files
├── entry/           # Entry points for different environments
├── models/          # Data models using Freezed
├── providers/       # Riverpod state management
└── main.dart        # Main application entry point
```

## 📱 Features

- **State Management**: Riverpod for reactive state management
- **Data Models**: Freezed for immutable data classes
- **JSON Serialization**: json_serializable for API communication
- **Environment Support**: Multiple environment configurations (dev, prod)
- **Modern UI**: Material Design 3 with theme support

## 🛠️ Development Guidelines

### State Management with Riverpod

- Use `@riverpod` annotation for creating providers
- Prefer `ConsumerWidget` over `StatelessWidget` when state is needed
- Use `ConsumerStatefulWidget` for complex stateful widgets
- Access providers using `ref.watch()` for reactive updates
- Use `ref.read()` for one-time actions

### Data Modeling with Freezed

- All data classes must use Freezed for immutability
- Include `@freezed` annotation on all model classes
- Use `@Default()` for optional fields with default values
- Include `@JsonValue()` for enum serialization
- Always generate both `.freezed.dart` and `.g.dart` files

### JSON Serialization

- Use `json_annotation` for JSON field customization
- Include `fromJson` and `toJson` factory constructors
- Use `@JsonKey()` for custom field mapping
- Generate serialization code with build_runner

### Code Generation

Run the following command to generate all necessary code:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

Or watch for changes:
```bash
flutter packages pub run build_runner watch
```

### File Naming Conventions

- **Models**: `snake_case.dart` (e.g., `user_profile.dart`)
- **Providers**: `snake_case_provider.dart` (e.g., `user_provider.dart`)
- **Generated files**: Automatically created with `.freezed.dart` and `.g.dart` extensions

### Model Structure Example

```dart
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String name,
    @Default('') String email,
    @Default(UserRole.user) UserRole role,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

enum UserRole {
  @JsonValue('admin')
  admin,
  @JsonValue('user')
  user,
}
```

### Provider Structure Example

```dart
@riverpod
class UserState extends _$UserState {
  @override
  User? build() => null;

  void setUser(User user) {
    state = user;
  }

  void clearUser() {
    state = null;
  }
}
```

## 🔧 Dependencies

### Core Dependencies
- `flutter_riverpod`: State management
- `riverpod_annotation`: Code generation for Riverpod
- `freezed_annotation`: Immutable data classes
- `json_annotation`: JSON serialization

### Dev Dependencies
- `build_runner`: Code generation
- `riverpod_generator`: Riverpod code generation
- `freezed`: Freezed code generation
- `json_serializable`: JSON serialization code generation

## 📝 Environment Configuration

The app supports multiple environments:
- **Development**: `.env.dev`
- **Production**: `.env.prod`

Environment variables are loaded based on the `ENVIRONMENT` build argument.

## 🚀 Build Commands

### Development
```bash
flutter run --dart-define=ENVIRONMENT=dev
```

### Production
```bash
flutter run --dart-define=ENVIRONMENT=prod
```

## 📚 Additional Resources

- [Riverpod Documentation](https://riverpod.dev/)
- [Freezed Documentation](https://pub.dev/packages/freezed)
- [JSON Serializable Documentation](https://pub.dev/packages/json_serializable)
- [Flutter Documentation](https://flutter.dev/)

## 🤝 Contributing

1. Follow the established coding conventions
2. Use Freezed for all data models
3. Implement proper JSON serialization
4. Write tests for new features
5. Update documentation as needed

## 📄 License

This project is licensed under the MIT License.
