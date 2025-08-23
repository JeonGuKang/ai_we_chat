import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/app_local_datasource.dart';
import '../../data/repositories/app_repository_impl.dart';
import '../../domain/use_cases/app_use_cases.dart';
import '../viewmodels/app_viewmodel.dart';

/// AppLocalDataSource Provider
final appLocalDataSourceProvider = Provider<AppLocalDataSource>((ref) {
  return AppLocalDataSourceImpl();
});

/// AppRepository Provider
final appRepositoryProvider = Provider<AppRepositoryImpl>((ref) {
  final localDataSource = ref.watch(appLocalDataSourceProvider);
  return AppRepositoryImpl(localDataSource);
});

/// Use Case Providers
final getAppStateProvider = Provider<GetAppState>((ref) {
  final repository = ref.watch(appRepositoryProvider);
  return GetAppState(repository);
});

final setThemeProvider = Provider<SetTheme>((ref) {
  final repository = ref.watch(appRepositoryProvider);
  return SetTheme(repository);
});

final setLanguageProvider = Provider<SetLanguage>((ref) {
  final repository = ref.watch(appRepositoryProvider);
  return SetLanguage(repository);
});

final setLoadingProvider = Provider<SetLoading>((ref) {
  final repository = ref.watch(appRepositoryProvider);
  return SetLoading(repository);
});

final resetAppStateProvider = Provider<ResetAppState>((ref) {
  final repository = ref.watch(appRepositoryProvider);
  return ResetAppState(repository);
});

/// AppViewModel Provider
final appViewModelProvider = ChangeNotifierProvider<AppViewModel>((ref) {
  return AppViewModel(
    getAppState: ref.watch(getAppStateProvider),
    setTheme: ref.watch(setThemeProvider),
    setLanguage: ref.watch(setLanguageProvider),
    setLoading: ref.watch(setLoadingProvider),
    resetAppState: ref.watch(resetAppStateProvider),
  );
});
