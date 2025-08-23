import 'package:flutter/foundation.dart';
import '../../domain/entities/app_state.dart';
import '../../domain/entities/app_theme.dart';
import '../../domain/use_cases/app_use_cases.dart';
import '../../core/error/failures.dart';

/// 앱 상태 관리 ViewModel
class AppViewModel extends ChangeNotifier {
  final GetAppState _getAppState;
  final SetTheme _setTheme;
  final SetLanguage _setLanguage;
  final SetLoading _setLoading;
  final ResetAppState _resetAppState;

  AppState _appState = const AppState();

  AppViewModel({
    required GetAppState getAppState,
    required SetTheme setTheme,
    required SetLanguage setLanguage,
    required SetLoading setLoading,
    required ResetAppState resetAppState,
  }) : _getAppState = getAppState,
       _setTheme = setTheme,
       _setLanguage = setLanguage,
       _setLoading = setLoading,
       _resetAppState = resetAppState {
    _initializeAppState();
  }

  /// 앱 상태 가져오기
  AppState get appState => _appState;

  /// 앱 상태 초기화
  Future<void> _initializeAppState() async {
    final result = await _getAppState();
    result.fold((failure) => _handleFailure(failure), (appState) {
      _appState = appState;
      notifyListeners();
    });
  }

  /// 테마 변경
  Future<void> changeTheme(AppTheme theme) async {
    final result = await _setTheme(theme);
    result.fold((failure) => _handleFailure(failure), (_) {
      _appState = _appState.copyWith(currentTheme: theme);
      notifyListeners();
    });
  }

  /// 언어 변경
  Future<void> changeLanguage(String language) async {
    final result = await _setLanguage(language);
    result.fold((failure) => _handleFailure(failure), (_) {
      _appState = _appState.copyWith(language: language);
      notifyListeners();
    });
  }

  /// 로딩 상태 변경
  Future<void> setLoading(bool isLoading) async {
    final result = await _setLoading(isLoading);
    result.fold((failure) => _handleFailure(failure), (_) {
      _appState = _appState.copyWith(isLoading: isLoading);
      notifyListeners();
    });
  }

  /// 앱 상태 초기화
  Future<void> resetAppState() async {
    final result = await _resetAppState();
    result.fold((failure) => _handleFailure(failure), (_) {
      _appState = const AppState();
      notifyListeners();
    });
  }

  /// 실패 처리
  void _handleFailure(Failure failure) {
    // TODO: 에러 처리 로직 구현
    // logger.e('AppViewModel Error: ${failure.toString()}');
  }

  /// 현재 테마 가져오기
  AppTheme get currentTheme => _appState.currentTheme;

  /// 현재 언어 가져오기
  String get currentLanguage => _appState.language;

  /// 로딩 상태 가져오기
  bool get isLoading => _appState.isLoading;
}
