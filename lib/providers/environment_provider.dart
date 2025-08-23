import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../config/environment.dart';
import '../models/index.dart';

part 'environment_provider.g.dart';

/// 환경 설정을 관리하는 Provider
@riverpod
class Environment extends _$Environment {
  @override
  EnvironmentData build() {
    return EnvironmentData(
      name: AppEnvironment.current.name,
      apiBaseUrl: AppEnvironment.apiBaseUrl,
      debugMode: AppEnvironment.debugMode,
      appName: AppEnvironment.appName,
    );
  }

  /// 환경 설정 업데이트
  void updateEnvironment(EnvironmentData data) {
    state = data;
  }

  /// API URL 업데이트
  void updateApiUrl(String apiUrl) {
    state = state.copyWith(apiBaseUrl: apiUrl);
  }

  /// 디버그 모드 토글
  void toggleDebugMode() {
    state = state.copyWith(debugMode: !state.debugMode);
  }
}
