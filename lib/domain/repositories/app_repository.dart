import '../entities/app_state.dart';
import '../entities/app_theme.dart';
import '../../core/utils/either.dart';
import '../../core/error/failures.dart';

/// 앱 상태 관리 리포지토리 인터페이스
abstract class AppRepository {
  /// 현재 앱 상태 가져오기
  Future<Either<Failure, AppState>> getAppState();

  /// 앱 상태 업데이트
  Future<Either<Failure, void>> updateAppState(AppState appState);

  /// 테마 변경
  Future<Either<Failure, void>> setTheme(AppTheme theme);

  /// 언어 변경
  Future<Either<Failure, void>> setLanguage(String language);

  /// 로딩 상태 변경
  Future<Either<Failure, void>> setLoading(bool isLoading);

  /// 앱 상태 초기화
  Future<Either<Failure, void>> resetAppState();
}
