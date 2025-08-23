# AI WeChat

AI WeChat은 flutter_dotenv를 사용하여 개발 환경과 상용 환경을 분리한 Flutter 애플리케이션입니다.

## 환경 설정

### 필수 파일
프로젝트를 실행하기 전에 환경 파일을 설정해야 합니다:

1. `.env.example` 파일을 참고하여 다음 파일들을 생성하세요:
   - `.env.dev` (개발 환경)
   - `.env.prod` (상용 환경)

### 환경 변수
각 환경 파일에는 다음 변수들이 포함되어야 합니다:
```
APP_NAME=앱 이름
API_BASE_URL=API 서버 URL
DEBUG_MODE=true/false
LOG_LEVEL=debug/info/error
ENVIRONMENT=development/production
```

## 실행 방법

### 별도 앱으로 설치하기 위한 실행 방법

#### Android (Flavor 사용)
```bash
# 개발 환경 - 별도 앱 (com.strongbulb.ai.wechat.ai_we_chat.dev)
flutter run --flavor dev --dart-define=ENVIRONMENT=dev

# 상용 환경 - 별도 앱 (com.strongbulb.ai.wechat.ai_we_chat)  
flutter run --flavor prod --dart-define=ENVIRONMENT=prod
```

#### iOS (Bundle ID 분리)
```bash
# 개발 환경 - 별도 앱 (com.strongbulb.ai.wechat.aiWeChat.dev)
flutter run --dart-define=ENVIRONMENT=dev --dart-define=BUNDLE_SUFFIX=.dev --dart-define=APP_NAME="AI WeChat Dev"

# 상용 환경 - 별도 앱 (com.strongbulb.ai.wechat.aiWeChat)
flutter run --dart-define=ENVIRONMENT=prod --dart-define=BUNDLE_SUFFIX= --dart-define=APP_NAME="AI WeChat"
```

### VS Code에서 실행
Run and Debug 패널에서 다음 옵션들을 사용할 수 있습니다:

**디버그 모드:**
- **Flutter (Dev Debug - Android)** - 개발 환경 Android 디버그
- **Flutter (Dev Debug - iOS)** - 개발 환경 iOS 디버그
- **Flutter (Prod Debug - Android)** - 상용 환경 Android 디버그  
- **Flutter (Prod Debug - iOS)** - 상용 환경 iOS 디버그

**릴리즈 모드:**
- **Flutter (Dev Release - Android)** - 개발 환경 Android 릴리즈
- **Flutter (Dev Release - iOS)** - 개발 환경 iOS 릴리즈
- **Flutter (Prod Release - Android)** - 상용 환경 Android 릴리즈
- **Flutter (Prod Release - iOS)** - 상용 환경 iOS 릴리즈

## 빌드

### Android (별도 앱으로 빌드)
```bash
# 개발용 APK - 별도 패키지
flutter build apk --flavor dev --dart-define=ENVIRONMENT=dev

# 상용 APK - 별도 패키지
flutter build apk --flavor prod --dart-define=ENVIRONMENT=prod

# 개발용 App Bundle - 별도 패키지
flutter build appbundle --flavor dev --dart-define=ENVIRONMENT=dev

# 상용 App Bundle - 별도 패키지
flutter build appbundle --flavor prod --dart-define=ENVIRONMENT=prod
```

### iOS (별도 앱으로 빌드)
```bash
# 개발용 - 별도 Bundle ID (.dev 접미사)
flutter build ios --dart-define=ENVIRONMENT=dev --dart-define=BUNDLE_SUFFIX=.dev --dart-define=APP_NAME="AI WeChat Dev"

# 상용 - 별도 Bundle ID (접미사 없음)
flutter build ios --dart-define=ENVIRONMENT=prod --dart-define=BUNDLE_SUFFIX= --dart-define=APP_NAME="AI WeChat"
```

## 환경별 특징

### 개발 환경 (dev)
- **Android 패키지**: `com.strongbulb.ai.wechat.ai_we_chat.dev`
- **iOS Bundle ID**: `com.strongbulb.ai.wechat.aiWeChat.dev`
- 앱 이름: "AI WeChat Dev"
- 디버그 모드 활성화
- 개발용 API 서버 사용
- **별도 앱으로 설치됨** (상용 버전과 동시 설치 가능)

### 상용 환경 (prod)
- **Android 패키지**: `com.strongbulb.ai.wechat.ai_we_chat`
- **iOS Bundle ID**: `com.strongbulb.ai.wechat.aiWeChat`
- 앱 이름: "AI WeChat"
- 디버그 모드 비활성화
- 상용 API 서버 사용

## 패키지 분리 효과

개발 환경과 상용 환경이 **완전히 별도의 앱**으로 설치되므로:
- 한 기기에 개발용 앱과 상용 앱을 동시에 설치 가능
- 각각 독립적인 데이터와 설정을 가짐
- 상용 앱에 영향 없이 개발/테스트 가능

## 개발 도구

### 의존성 설치
```bash
flutter pub get
```

### 코드 분석
```bash
flutter analyze
```

### 코드 포맷팅
```bash
flutter format .
```

### 테스트 실행
```bash
flutter test
```

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
