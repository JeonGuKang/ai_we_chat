import 'package:freezed_annotation/freezed_annotation.dart';
import 'app_theme.dart';

part 'app_state.freezed.dart';
part 'app_state.g.dart';

/// 앱 상태 엔티티
@freezed
class AppState with _$AppState {
  const factory AppState({
    @Default(false) bool isLoading,
    @Default(AppTheme.light) AppTheme currentTheme,
    @Default('ko') String language,
  }) = _AppState;

  factory AppState.fromJson(Map<String, dynamic> json) =>
      _$AppStateFromJson(json);
}
