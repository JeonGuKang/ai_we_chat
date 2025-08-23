import '../../domain/entities/app_state.dart';
import '../../core/error/exceptions.dart';

/// 앱 상태 로컬 데이터 소스 인터페이스
abstract class AppLocalDataSource {
  /// 앱 상태 가져오기
  Future<AppState> getAppState();

  /// 앱 상태 저장
  Future<void> saveAppState(AppState appState);

  /// 앱 상태 삭제
  Future<void> deleteAppState();
}

/// AppLocalDataSource 구현체 (SharedPreferences 사용)
class AppLocalDataSourceImpl implements AppLocalDataSource {
  static const String _appStateKey = 'app_state';

  @override
  Future<AppState> getAppState() async {
    try {
      // TODO: SharedPreferences 구현
      // 실제로는 SharedPreferences에서 데이터를 가져와야 함
      // 현재는 기본값 반환
      return const AppState();
    } catch (e) {
      throw CacheException('앱 상태를 가져올 수 없습니다: $e');
    }
  }

  @override
  Future<void> saveAppState(AppState appState) async {
    try {
      // TODO: SharedPreferences 구현
      // 실제로는 SharedPreferences에 데이터를 저장해야 함
      await Future.delayed(const Duration(milliseconds: 100));
    } catch (e) {
      throw CacheException('앱 상태를 저장할 수 없습니다: $e');
    }
  }

  @override
  Future<void> deleteAppState() async {
    try {
      // TODO: SharedPreferences 구현
      // 실제로는 SharedPreferences에서 데이터를 삭제해야 함
      await Future.delayed(const Duration(milliseconds: 100));
    } catch (e) {
      throw CacheException('앱 상태를 삭제할 수 없습니다: $e');
    }
  }
}
