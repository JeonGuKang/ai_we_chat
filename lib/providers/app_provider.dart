import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/index.dart';

part 'app_provider.g.dart';

/// 앱의 전역 상태를 관리하는 Provider
@riverpod
class AppState extends _$AppState {
  @override
  AppStateData build() {
    return const AppStateData(
      isLoading: false,
      currentTheme: AppTheme.light,
      language: 'ko',
    );
  }

  /// 로딩 상태 변경
  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  /// 테마 변경
  void setTheme(AppTheme theme) {
    state = state.copyWith(currentTheme: theme);
  }

  /// 언어 변경
  void setLanguage(String language) {
    state = state.copyWith(language: language);
  }

  /// 앱 상태 초기화
  void reset() {
    state = const AppStateData(
      isLoading: false,
      currentTheme: AppTheme.light,
      language: 'ko',
    );
  }
}
