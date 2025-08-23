import '../../domain/repositories/app_repository.dart';
import '../../domain/entities/app_state.dart';
import '../../domain/entities/app_theme.dart';
import '../../core/utils/either.dart';
import '../../core/error/failures.dart';
import '../../core/error/exceptions.dart';
import '../datasources/app_local_datasource.dart';

/// AppRepository 구현체
class AppRepositoryImpl implements AppRepository {
  final AppLocalDataSource localDataSource;

  AppRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, AppState>> getAppState() async {
    try {
      final appState = await localDataSource.getAppState();
      return Right(appState);
    } on CacheException catch (e) {
      return Left(Failure.cacheFailure(message: e.message));
    } catch (e) {
      return Left(Failure.unknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateAppState(AppState appState) async {
    try {
      await localDataSource.saveAppState(appState);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(Failure.cacheFailure(message: e.message));
    } catch (e) {
      return Left(Failure.unknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setTheme(AppTheme theme) async {
    try {
      final currentState = await localDataSource.getAppState();
      final newState = currentState.copyWith(currentTheme: theme);
      await localDataSource.saveAppState(newState);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(Failure.cacheFailure(message: e.message));
    } catch (e) {
      return Left(Failure.unknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setLanguage(String language) async {
    try {
      final currentState = await localDataSource.getAppState();
      final newState = currentState.copyWith(language: language);
      await localDataSource.saveAppState(newState);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(Failure.cacheFailure(message: e.message));
    } catch (e) {
      return Left(Failure.unknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setLoading(bool isLoading) async {
    try {
      final currentState = await localDataSource.getAppState();
      final newState = currentState.copyWith(isLoading: isLoading);
      await localDataSource.saveAppState(newState);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(Failure.cacheFailure(message: e.message));
    } catch (e) {
      return Left(Failure.unknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> resetAppState() async {
    try {
      const defaultState = AppState();
      await localDataSource.saveAppState(defaultState);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(Failure.cacheFailure(message: e.message));
    } catch (e) {
      return Left(Failure.unknownFailure(message: e.toString()));
    }
  }
}
