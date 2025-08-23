# AI Agent Development Rules

이 문서는 AI 에이전트가 이 Flutter 프로젝트에서 코드를 작성할 때 따라야 할 규칙들을 정의합니다.

## 🎯 핵심 원칙

### 1. 상태 관리 (State Management)
- **반드시 Riverpod을 사용**하여 상태를 관리
- `@riverpod` 어노테이션을 사용하여 Provider 생성
- `ConsumerWidget`과 `ConsumerStatefulWidget` 사용
- `ref.watch()`로 반응형 상태 감시, `ref.read()`로 일회성 액션 실행

### 2. 데이터 모델링 (Data Modeling)
- **모든 데이터 클래스는 Freezed를 사용**하여 생성
- `@freezed` 어노테이션 필수
- `@Default()` 값으로 선택적 필드의 기본값 설정
- `@JsonValue()`로 enum 직렬화 지원
- 항상 `.freezed.dart`와 `.g.dart` 파일 생성

### 3. JSON 직렬화 (JSON Serialization)
- `json_annotation`을 사용하여 JSON 필드 커스터마이징
- `fromJson`과 `toJson` 팩토리 생성자 필수
- `@JsonKey()`로 커스텀 필드 매핑
- build_runner로 직렬화 코드 생성

## 📁 파일 구조 규칙

### 디렉토리 구조
```
lib/
├── models/          # Freezed 데이터 모델
├── providers/       # Riverpod 상태 관리
├── config/          # 설정 파일
├── entry/           # 환경별 진입점
└── main.dart        # 메인 앱
```

### 파일 명명 규칙
- **모델**: `snake_case.dart` (예: `user_profile.dart`)
- **프로바이더**: `snake_case_provider.dart` (예: `user_provider.dart`)
- **생성된 파일**: 자동으로 `.freezed.dart`와 `.g.dart` 확장자 생성

## 🛠️ 코드 생성 규칙

### build_runner 실행
새로운 모델이나 프로바이더를 추가한 후에는 반드시 다음 명령어 실행:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### 코드 생성 순서
1. Freezed 모델 클래스 작성
2. Provider 클래스 작성
3. build_runner 실행
4. 생성된 코드 확인
5. 앱 테스트

## 📝 코드 작성 예시

### Freezed 모델 예시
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

### Riverpod Provider 예시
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

### Consumer Widget 예시
```dart
class UserProfile extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userStateProvider);
    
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

### 대신 사용해야 할 것들
- ✅ `ref.watch()`와 `ref.read()` 사용
- ✅ `ConsumerWidget`과 `ConsumerStatefulWidget` 사용
- ✅ Freezed의 자동 생성 메서드 사용
- ✅ build_runner로 코드 자동 생성

## 🔄 코드 수정 시 체크리스트

새로운 기능을 추가하거나 기존 코드를 수정할 때 다음 사항들을 확인:

1. **모델 클래스**
   - [ ] `@freezed` 어노테이션 사용
   - [ ] `fromJson` 팩토리 생성자 포함
   - [ ] `@Default()` 값으로 기본값 설정
   - [ ] enum에 `@JsonValue()` 사용

2. **Provider 클래스**
   - [ ] `@riverpod` 어노테이션 사용
   - [ ] `build()` 메서드 구현
   - [ ] 상태 변경 메서드에서 `state =` 사용

3. **Widget 클래스**
   - [ ] 상태가 필요하면 `ConsumerWidget` 사용
   - [ ] 복잡한 상태면 `ConsumerStatefulWidget` 사용
   - [ ] `ref.watch()`로 상태 감시
   - [ ] `ref.read()`로 액션 실행

4. **코드 생성**
   - [ ] build_runner 실행
   - [ ] 생성된 파일들 확인
   - [ ] 컴파일 오류 없음 확인

## 📚 참고 자료

- [Riverpod 공식 문서](https://riverpod.dev/)
- [Freezed 공식 문서](https://pub.dev/packages/freezed)
- [JSON Serializable 공식 문서](https://pub.dev/packages/json_serializable)
- [Flutter 공식 문서](https://flutter.dev/)

## 🎯 성공 기준

이 규칙들을 올바르게 따를 때:
- ✅ 불변성(immutability) 보장
- ✅ 타입 안전성(type safety) 확보
- ✅ 코드 재사용성 향상
- ✅ 유지보수성 개선
- ✅ 성능 최적화
- ✅ 일관된 코드 스타일 유지

---

**중요**: 이 규칙들은 프로젝트의 품질과 일관성을 유지하기 위한 것입니다. 모든 AI 에이전트는 이 규칙들을 엄격히 따라야 합니다.
