# AI We Chat

AI We Chat is a Flutter application that demonstrates modern Flutter development practices including Clean Architecture, MVVM pattern, state management with Riverpod, and data modeling with Freezed.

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
3. Generate code:
   ```bash
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## 🏗️ Project Structure (Clean Architecture + MVVM)

```
lib/
├── core/                    # Core utilities and shared components
│   ├── constants/          # App constants
│   ├── error/              # Error handling (Failures, Exceptions)
│   └── utils/              # Utility classes (Either, etc.)
├── data/                   # Data Layer
│   ├── datasources/        # Data sources (Local, Remote)
│   └── repositories/       # Repository implementations
├── domain/                 # Domain Layer (Business Logic)
│   ├── entities/           # Business entities
│   ├── repositories/       # Repository interfaces
│   └── use_cases/          # Business use cases
├── presentation/           # Presentation Layer (UI)
│   ├── providers/          # Riverpod providers
│   ├── viewmodels/         # MVVM ViewModels
│   └── views/              # UI screens and widgets
├── config/                 # Configuration files
├── entry/                  # Environment entry points
└── main.dart               # Main application entry point
```

## 📱 Features

- **Clean Architecture**: Separation of concerns with clear layer boundaries
- **MVVM Pattern**: Model-View-ViewModel architecture for UI logic
- **State Management**: Riverpod for reactive state management
- **Data Models**: Freezed for immutable data classes
- **JSON Serialization**: json_serializable for API communication
- **Error Handling**: Comprehensive error handling with Either type
- **Environment Support**: Multiple environment configurations (dev, prod)
- **Modern UI**: Material Design 3 with theme support

## 🛠️ Development Guidelines

### Clean Architecture Principles

1. **Domain Layer** (Business Logic)
   - Entities: Core business objects
   - Use Cases: Business operations
   - Repository Interfaces: Data access contracts

2. **Data Layer** (Data Management)
   - Repository Implementations: Data access logic
   - Data Sources: Local/Remote data providers
   - Data Models: API/Database data structures

3. **Presentation Layer** (UI Logic)
   - ViewModels: Business logic for UI
   - Views: UI components
   - Providers: State management

### MVVM Pattern

- **Model**: Domain entities and business logic
- **View**: UI components (Widgets)
- **ViewModel**: Business logic and state management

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

### Error Handling

- Use `Either<Failure, Success>` for error handling
- Define specific failure types for different error scenarios
- Handle errors gracefully in ViewModels
- Provide user-friendly error messages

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

- **Entities**: `snake_case.dart` (e.g., `user_profile.dart`)
- **Use Cases**: `snake_case.dart` (e.g., `get_user_profile.dart`)
- **Repositories**: `snake_case_repository.dart` (e.g., `user_repository.dart`)
- **ViewModels**: `snake_case_viewmodel.dart` (e.g., `user_viewmodel.dart`)
- **Providers**: `snake_case_providers.dart` (e.g., `user_providers.dart`)

## 📝 Code Examples

### Entity Definition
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
```

### Use Case Implementation
```dart
class GetUserProfile {
  final UserRepository repository;

  GetUserProfile(this.repository);

  Future<Either<Failure, User>> call(String userId) {
    return repository.getUser(userId);
  }
}
```

### Repository Interface
```dart
abstract class UserRepository {
  Future<Either<Failure, User>> getUser(String id);
  Future<Either<Failure, List<User>>> getAllUsers();
  Future<Either<Failure, void>> saveUser(User user);
}
```

### ViewModel Implementation
```dart
class UserViewModel extends StateNotifier<User?> {
  final GetUserProfile _getUserProfile;

  UserViewModel(this._getUserProfile) : super(null);

  Future<void> loadUser(String userId) async {
    final result = await _getUserProfile(userId);
    result.fold(
      (failure) => _handleFailure(failure),
      (user) => state = user,
    );
  }
}
```

### Provider Setup
```dart
@riverpod
UserViewModel userViewModel(UserViewModelRef ref) {
  return UserViewModel(
    ref.watch(getUserProfileProvider),
  );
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

- [Clean Architecture Guide](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [MVVM Pattern](https://en.wikipedia.org/wiki/Model%E2%80%93view%E2%80%93viewmodel)
- [Riverpod Documentation](https://riverpod.dev/)
- [Freezed Documentation](https://pub.dev/packages/freezed)
- [JSON Serializable Documentation](https://pub.dev/packages/json_serializable)
- [Flutter Documentation](https://flutter.dev/)

## 🤝 Contributing

1. Follow Clean Architecture principles
2. Implement MVVM pattern for UI logic
3. Use Freezed for all data models
4. Implement proper error handling with Either
5. Write tests for new features
6. Update documentation as needed

## 📄 License

This project is licensed under the MIT License.
