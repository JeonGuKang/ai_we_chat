import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/app_state.dart';
import '../../domain/entities/app_theme.dart';

/// 앱 상태를 관리하는 단일 Provider
class AppProvider extends StateNotifier<AppState> {
  AppProvider() : super(const AppState());

  /// 테마 변경
  void changeTheme(AppTheme theme) {
    state = state.copyWith(currentTheme: theme);
  }

  /// 언어 변경
  void changeLanguage(String language) {
    state = state.copyWith(language: language);
  }

  /// 로딩 상태 변경
  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  /// 앱 상태 초기화
  void resetAppState() {
    state = const AppState();
  }

  /// 로딩 상태 토글
  void toggleLoading() {
    state = state.copyWith(isLoading: !state.isLoading);
  }

  /// 현재 테마 가져오기
  AppTheme get currentTheme => state.currentTheme;

  /// 현재 언어 가져오기
  String get currentLanguage => state.language;

  /// 로딩 상태 가져오기
  bool get isLoading => state.isLoading;
}

/// AppProvider 인스턴스
final appProvider = StateNotifierProvider<AppProvider, AppState>((ref) {
  return AppProvider();
});
