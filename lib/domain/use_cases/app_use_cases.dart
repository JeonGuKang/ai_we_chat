import '../entities/app_state.dart';
import '../entities/app_theme.dart';
import '../repositories/app_repository.dart';
import '../../core/utils/either.dart';
import '../../core/error/failures.dart';

/// 앱 상태 가져오기 use case
class GetAppState {
  final AppRepository repository;

  GetAppState(this.repository);

  Future<Either<Failure, AppState>> call() {
    return repository.getAppState();
  }
}

/// 테마 변경 use case
class SetTheme {
  final AppRepository repository;

  SetTheme(this.repository);

  Future<Either<Failure, void>> call(AppTheme theme) {
    return repository.setTheme(theme);
  }
}

/// 언어 변경 use case
class SetLanguage {
  final AppRepository repository;

  SetLanguage(this.repository);

  Future<Either<Failure, void>> call(String language) {
    return repository.setLanguage(language);
  }
}

/// 로딩 상태 변경 use case
class SetLoading {
  final AppRepository repository;

  SetLoading(this.repository);

  Future<Either<Failure, void>> call(bool isLoading) {
    return repository.setLoading(isLoading);
  }
}

/// 앱 상태 초기화 use case
class ResetAppState {
  final AppRepository repository;

  ResetAppState(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.resetAppState();
  }
}
