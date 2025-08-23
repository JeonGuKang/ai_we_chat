import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_state_data.freezed.dart';
part 'app_state_data.g.dart';

/// 앱 상태 데이터 모델
@freezed
class AppStateData with _$AppStateData {
  const factory AppStateData({
    @Default(false) bool isLoading,
    @Default(AppTheme.light) AppTheme currentTheme,
    @Default('ko') String language,
  }) = _AppStateData;

  factory AppStateData.fromJson(Map<String, dynamic> json) =>
      _$AppStateDataFromJson(json);
}

/// 앱 테마 enum
enum AppTheme {
  @JsonValue('light')
  light,
  @JsonValue('dark')
  dark,
  @JsonValue('system')
  system,
}
