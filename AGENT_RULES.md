# AI Agent Development Rules

이 문서는 AI 에이전트가 이 Flutter 프로젝트에서 코드를 작성할 때 따라야 할 규칙들을 정의합니다.

## 🎯 핵심 원칙

### 1. 클린 아키텍처 (Clean Architecture)
- **도메인 레이어**: 비즈니스 로직과 엔티티
- **데이터 레이어**: 데이터 접근과 저장소 구현
- **프레젠테이션 레이어**: UI 로직과 상태 관리
- **의존성 방향**: 외부 → 내부 (Presentation → Domain ← Data)

### 2. MVVM 디자인 패턴
- **Model**: 도메인 엔티티와 비즈니스 로직
- **View**: UI 컴포넌트 (Widgets)
- **ViewModel**: UI를 위한 비즈니스 로직과 상태 관리

### 3. 상태 관리 (State Management)
- **반드시 Riverpod을 사용**하여 상태를 관리
- `@riverpod` 어노테이션을 사용하여 Provider 생성
- `ConsumerWidget`과 `ConsumerStatefulWidget` 사용
- `ref.watch()`로 반응형 상태 감시, `ref.read()`로 일회성 액션 실행

### 4. 데이터 모델링 (Data Modeling)
- **모든 데이터 클래스는 Freezed를 사용**하여 생성
- `@freezed` 어노테이션 필수
- `@Default()` 값으로 선택적 필드의 기본값 설정
- `@JsonValue()`로 enum 직렬화 지원
- 항상 `.freezed.dart`와 `.g.dart` 파일 생성

### 5. 에러 처리 (Error Handling)
- **Either<Failure, Success> 타입 사용**하여 에러 처리
- 구체적인 Failure 타입 정의
- ViewModel에서 에러를 우아하게 처리
- 사용자 친화적인 에러 메시지 제공

## 📁 파일 구조 규칙

### 디렉토리 구조
```
lib/
├── core/                    # 핵심 유틸리티와 공유 컴포넌트
│   ├── constants/          # 앱 상수
│   ├── error/              # 에러 처리 (Failures, Exceptions)
│   └── utils/              # 유틸리티 클래스 (Either 등)
├── data/                   # 데이터 레이어
│   ├── datasources/        # 데이터 소스 (로컬, 원격)
│   └── repositories/       # 저장소 구현체
├── domain/                 # 도메인 레이어 (비즈니스 로직)
│   ├── entities/           # 비즈니스 엔티티
│   ├── repositories/       # 저장소 인터페이스
│   └── use_cases/          # 비즈니스 유스케이스
├── presentation/           # 프레젠테이션 레이어 (UI)
│   ├── providers/          # Riverpod 프로바이더
│   ├── viewmodels/         # MVVM 뷰모델
│   └── views/              # UI 화면과 위젯
├── config/                 # 설정 파일
├── entry/                  # 환경별 진입점
└── main.dart               # 메인 앱
```

### 파일 명명 규칙
- **엔티티**: `snake_case.dart` (예: `user_profile.dart`)
- **유스케이스**: `snake_case.dart` (예: `get_user_profile.dart`)
- **저장소**: `snake_case_repository.dart` (예: `user_repository.dart`)
- **뷰모델**: `snake_case_viewmodel.dart` (예: `user_viewmodel.dart`)
- **프로바이더**: `snake_case_providers.dart` (예: `user_providers.dart`)

## 🛠️ 코드 생성 규칙

### build_runner 실행
새로운 모델이나 프로바이더를 추가한 후에는 반드시 다음 명령어 실행:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### 코드 생성 순서
1. 도메인 엔티티 정의
2. 저장소 인터페이스 정의
3. 유스케이스 구현
4. 데이터 소스 구현
5. 저장소 구현체 작성
6. 뷰모델 구현
7. 프로바이더 설정
8. build_runner 실행
9. 생성된 코드 확인
10. 앱 테스트

## 📝 코드 작성 예시

### 도메인 엔티티 예시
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

### 유스케이스 예시
```dart
class GetUserProfile {
  final UserRepository repository;

  GetUserProfile(this.repository);

  Future<Either<Failure, User>> call(String userId) {
    return repository.getUser(userId);
  }
}
```

### 저장소 인터페이스 예시
```dart
abstract class UserRepository {
  Future<Either<Failure, User>> getUser(String id);
  Future<Either<Failure, List<User>>> getAllUsers();
  Future<Either<Failure, void>> saveUser(User user);
}
```

### 뷰모델 예시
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

  void _handleFailure(Failure failure) {
    // TODO: 에러 처리 로직 구현
  }
}
```

### 프로바이더 예시
```dart
@riverpod
UserViewModel userViewModel(UserViewModelRef ref) {
  return UserViewModel(
    ref.watch(getUserProfileProvider),
  );
}
```

### Consumer Widget 예시
```dart
class UserProfile extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userViewModelProvider);
    
    return user == null
        ? const CircularProgressIndicator()
        : Text('Hello, ${user.name}');
  }
}
```

## ⚠️ 금지사항

### 사용하지 말아야 할 것들
- ❌ `setState()` 사용 금지
- ❌ 일반 `StatelessWidget`이나 `StatefulWidget` 사용 금지 (상태가 필요한 경우)
- ❌ 수동으로 `copyWith`, `==`, `hashCode` 구현 금지
- ❌ 수동으로 JSON 직렬화 코드 작성 금지
- ❌ 레이어 간 직접 의존성 금지 (의존성 역전 원칙 준수)
- ❌ 비즈니스 로직을 UI 레이어에 작성 금지

### 대신 사용해야 할 것들
- ✅ `ref.watch()`와 `ref.read()` 사용
- ✅ `ConsumerWidget`과 `ConsumerStatefulWidget` 사용
- ✅ Freezed의 자동 생성 메서드 사용
- ✅ build_runner로 코드 자동 생성
- ✅ Either 타입으로 에러 처리
- ✅ 클린 아키텍처 레이어 분리
- ✅ MVVM 패턴으로 UI 로직 분리

## 🔄 코드 수정 시 체크리스트

새로운 기능을 추가하거나 기존 코드를 수정할 때 다음 사항들을 확인:

1. **도메인 레이어**
   - [ ] 엔티티에 `@freezed` 어노테이션 사용
   - [ ] `fromJson` 팩토리 생성자 포함
   - [ ] `@Default()` 값으로 기본값 설정
   - [ ] enum에 `@JsonValue()` 사용
   - [ ] 저장소 인터페이스 정의
   - [ ] 유스케이스 구현

2. **데이터 레이어**
   - [ ] 데이터 소스 구현
   - [ ] 저장소 구현체 작성
   - [ ] 에러 처리 (Either 타입 사용)

3. **프레젠테이션 레이어**
   - [ ] 뷰모델에서 비즈니스 로직 처리
   - [ ] `@riverpod` 어노테이션 사용
   - [ ] `build()` 메서드 구현
   - [ ] 상태 변경 메서드에서 `state =` 사용

4. **UI 컴포넌트**
   - [ ] 상태가 필요하면 `ConsumerWidget` 사용
   - [ ] 복잡한 상태면 `ConsumerStatefulWidget` 사용
   - [ ] `ref.watch()`로 상태 감시
   - [ ] `ref.read()`로 액션 실행

5. **코드 생성**
   - [ ] build_runner 실행
   - [ ] 생성된 파일들 확인
   - [ ] 컴파일 오류 없음 확인

## 📚 참고 자료

- [Clean Architecture Guide](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [MVVM Pattern](https://en.wikipedia.org/wiki/Model%E2%80%93view%E2%80%93viewmodel)
- [Riverpod 공식 문서](https://riverpod.dev/)
- [Freezed 공식 문서](https://pub.dev/packages/freezed)
- [JSON Serializable 공식 문서](https://pub.dev/packages/json_serializable)
- [Flutter 공식 문서](https://flutter.dev/)

## 🎯 성공 기준

이 규칙들을 올바르게 따를 때:
- ✅ 클린 아키텍처 원칙 준수
- ✅ MVVM 패턴으로 UI 로직 분리
- ✅ 불변성(immutability) 보장
- ✅ 타입 안전성(type safety) 확보
- ✅ 에러 처리의 일관성
- ✅ 코드 재사용성 향상
- ✅ 유지보수성 개선
- ✅ 성능 최적화
- ✅ 일관된 코드 스타일 유지

---

**중요**: 이 규칙들은 프로젝트의 품질과 일관성을 유지하기 위한 것입니다. 모든 AI 에이전트는 이 규칙들을 엄격히 따라야 합니다.
