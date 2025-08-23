import 'package:freezed_annotation/freezed_annotation.dart';

part 'environment_data.freezed.dart';
part 'environment_data.g.dart';

/// 환경 설정 데이터 모델
@freezed
class EnvironmentData with _$EnvironmentData {
  const factory EnvironmentData({
    required String name,
    required String apiBaseUrl,
    @Default(false) bool debugMode,
    required String appName,
  }) = _EnvironmentData;

  factory EnvironmentData.fromJson(Map<String, dynamic> json) =>
      _$EnvironmentDataFromJson(json);
}
